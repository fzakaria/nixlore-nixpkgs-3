From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: add surfaceless egl platform
Date: Tue, 13 Aug 2019 15:45:59 +0000
Message-ID: <66542.c520891371@nixpkgs.nixlore.dev>
In-Reply-To: <66542@nixpkgs.nixlore.dev>
References: <66542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66542#issuecomment-520891371
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it's good that surfaceless is last. Surfaceless is the least featureful---no display---and this means we can safely backport because x11 and others will always be preferred.

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bump Zope packages to support Python 3.6
Date: Wed, 19 Jul 2017 15:29:24 +0000
Message-ID: <27351.c316424244@nixpkgs.nixlore.dev>
In-Reply-To: <27351@nixpkgs.nixlore.dev>
References: <27351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27351#issuecomment-316424244
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that this caused quite a rebuild on Hydra, probably due to `zope.interface`.

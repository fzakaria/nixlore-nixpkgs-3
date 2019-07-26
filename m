From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: 241.0.0 -> 255.0.0
Date: Fri, 26 Jul 2019 17:18:04 +0000
Message-ID: <65417.c515532676@nixpkgs.nixlore.dev>
In-Reply-To: <65417@nixpkgs.nixlore.dev>
References: <65417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65417#issuecomment-515532676
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you check if any of the installPhase needed to be updated? that phase is pretty heavy and depends on the source internals so some things might have changed since the last release.

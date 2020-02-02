From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waf: 2.0.18 -> 2.0.19
Date: Sun, 02 Feb 2020 18:51:38 +0000
Message-ID: <79105.c581164942@nixpkgs.nixlore.dev>
In-Reply-To: <79105@nixpkgs.nixlore.dev>
References: <79105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79105#issuecomment-581164942
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build waf

I've run through several iterations of `nix-build -A waf --check`, and it appears to be stable; while this exact patch didn't get merged, the maintainer applied a different sort to accomplish the same thing.

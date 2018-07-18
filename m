From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Wed, 18 Jul 2018 01:57:12 +0000
Message-ID: <41340.c405783839@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-405783839
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if this should be clear to me via https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-405272346, but does anybody understand _why_ the duplicates are in `NIX_LDFLAGS` and `NIX_BUILD_LDFLAGS`?

I see flags like `strictDeps` flying around but I don't really know what that does so it would be great if somebody could explain this to me.

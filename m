From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc bootstrap binary: 8.2.1 -> 8.2.2
Date: Tue, 20 Nov 2018 00:13:08 +0000
Message-ID: <50808.rc234829260@nixpkgs.nixlore.dev>
In-Reply-To: <50808.patch.51a79e91c093@nixpkgs.nixlore.dev>
References: <50808@nixpkgs.nixlore.dev> <50808.patch.51a79e91c093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50808#discussion_r234829260
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.2.2-binary.nix b/pkgs/development/compilers/ghc/8.2.2-binary.nix
> @@ -24,30 +24,30 @@ let
>  in

If you like I could change line 20 at the same time, since this is going to cause a rebuild already.

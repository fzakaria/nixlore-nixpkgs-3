From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: 2025-2 -> 2026
Date: Thu, 03 Dec 2026 12:20:15 +0000
Message-ID: <596822.rc4784567233@nixpkgs.nixlore.dev>
In-Reply-To: <596822.patch.7697ffb258b1@nixpkgs.nixlore.dev>
References: <596822@nixpkgs.nixlore.dev> <596822.patch.7697ffb258b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596822#discussion_r4784567233
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203122015.ytgydmKBInTEPEK_hQoqIzSCqYhwVFLzWHhWB8AChnk@z>

> diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
> @@ -191,8 +151,6 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    # The z3 version isabelle uses is only built for x86_64
>    # even though it can work on apple-silicon with rosetta, leave this up to the user
> -  # TODO: revert me to be on all platforms but aarch64-linux on Isabelle2026
> -  # They managed to rebuild z3 for aarch64-darwin for Isabelle2026

Please actually action this comment below

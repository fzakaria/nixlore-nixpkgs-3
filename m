From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: 8.1p1 -> 8.2p1
Date: Sun, 01 Mar 2020 06:11:47 +0000
Message-ID: <80196.rc386080451@nixpkgs.nixlore.dev>
In-Reply-To: <80196.patch.7a36038dfa49@nixpkgs.nixlore.dev>
References: <80196@nixpkgs.nixlore.dev> <80196.patch.7a36038dfa49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80196#discussion_r386080451
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -41,15 +43,7 @@ stdenv.mkDerivation rec {
>        ./dont_create_privsep_path.patch
>  
>        ./ssh-keysign.patch

what happened to `/detect_apple_ld.patch` from https://github.com/NixOS/nixpkgs/pull/81368 here?

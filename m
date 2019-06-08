From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boehm-gc: remove libatomic_ops, guile: 2.2.3 -> 2.2.4
Date: Sat, 08 Jun 2019 03:24:27 +0000
Message-ID: <62850.rc291792672@nixpkgs.nixlore.dev>
In-Reply-To: <62850.rc291792084@nixpkgs.nixlore.dev>
References: <62850@nixpkgs.nixlore.dev> <62850.rc291792084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62850#discussion_r291792672
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boehm-gc/default.nix b/pkgs/development/libraries/boehm-gc/default.nix
> @@ -14,9 +14,6 @@ stdenv.mkDerivation rec {
>      sha256 = "1798rp3mcfkgs38ynkbg2p47bq59pisrc6mn0l20pb5iczf0ssj3";
>    };
>  
> -  buildInputs = [ libatomic_ops ];

I was able to compile boehm-gc and nix for armv7l

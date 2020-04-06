From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atari800: 4.0.0 -> 4.2.0
Date: Mon, 06 Apr 2020 05:12:19 +0000
Message-ID: <83821.rc403833166@nixpkgs.nixlore.dev>
In-Reply-To: <83821.patch.1eb523b5d048@nixpkgs.nixlore.dev>
References: <83821@nixpkgs.nixlore.dev> <83821.patch.1eb523b5d048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83821#discussion_r403833166
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/atari800/default.nix b/pkgs/misc/emulators/atari800/default.nix
> @@ -23,10 +27,8 @@ stdenv.mkDerivation rec{
>      "--enable-riodevice"
>    ];
>  
> -  preConfigure = "cd src";
> -
>    meta = {
> -    homepage = http://atari800.sourceforge.net/;
> +    homepage = "http://atari800.github.io/";

```suggestion
    homepage = "https://atari800.github.io/";
```

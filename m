From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcbor: 2019-02-23 -> 2019-07-25
Date: Thu, 22 Aug 2019 19:45:43 +0000
Message-ID: <67289.rc316854553@nixpkgs.nixlore.dev>
In-Reply-To: <67289.patch.063b61933825@nixpkgs.nixlore.dev>
References: <67289@nixpkgs.nixlore.dev> <67289.patch.063b61933825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67289#discussion_r316854553
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcbor/default.nix b/pkgs/development/libraries/libcbor/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "libcbor";
> -  version = "2019-02-23";
> +  version = "2019-07-25";

https://nixos.org/nixpkgs/manual/#sec-package-naming 
says to append unstable to name, but for the case of pname, i think it makes more sense to prefix version. 
```suggestion
  version = "unstable-2019-07-25";
```

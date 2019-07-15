From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bro: 2.5.5 -> 2.6.2
Date: Mon, 15 Jul 2019 20:46:57 +0000
Message-ID: <62695.rc303628702@nixpkgs.nixlore.dev>
In-Reply-To: <62695.patch.6767f66303db@nixpkgs.nixlore.dev>
References: <62695@nixpkgs.nixlore.dev> <62695.patch.6767f66303db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62695#discussion_r303628702
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ids/bro/default.nix b/pkgs/applications/networking/ids/bro/default.nix
> @@ -2,16 +2,20 @@
>  , geoip, gperftools, python, swig }:
>  
>  stdenv.mkDerivation rec {
> -  name = "bro-2.5.5";
> +  name = "bro-2.6.2";
>  
>    src = fetchurl {
>      url = "https://www.bro.org/downloads/${name}.tar.gz";

With the renaming of the project, this address now forwards to the new domain. So perhaps the domain should already be updated.

```nix
url = "https://www.zeek.org/downloads/${name}.tar.gz";
```

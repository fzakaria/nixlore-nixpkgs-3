From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elastix: 4.9.0 -> 5.0.0 (and mark unbroken)
Date: Sat, 16 Nov 2019 21:17:18 +0000
Message-ID: <71710.rc347107546@nixpkgs.nixlore.dev>
In-Reply-To: <71710.patch.b61873070882@nixpkgs.nixlore.dev>
References: <71710@nixpkgs.nixlore.dev> <71710.patch.b61873070882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71710#discussion_r347107546
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/biology/elastix/default.nix b/pkgs/development/libraries/science/biology/elastix/default.nix
> @@ -2,12 +2,12 @@
>  
>  stdenv.mkDerivation rec {
>    pname    = "elastix";
> -  pversion = "4.9.0";
> +  pversion = "5.0.0";
>    name  = "${pname}-${pversion}";

Just
```nix
    pname = "elastix";
    version = "5.0.0";
```
is enough (`name` will be defined automatically)

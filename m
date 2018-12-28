From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iverilog: 2017.08.12 -> 2018.12.15
Date: Fri, 28 Dec 2018 05:01:17 +0000
Message-ID: <52994.rc244262987@nixpkgs.nixlore.dev>
In-Reply-To: <52994.patch.f289733cdca3@nixpkgs.nixlore.dev>
References: <52994@nixpkgs.nixlore.dev> <52994.patch.f289733cdca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52994#discussion_r244262987
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/verilog/default.nix b/pkgs/applications/science/electronics/verilog/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    name = "iverilog-${version}";
> -  version = "2017.08.12";
> +  version = "2018.12.15";

```suggestion
  version = "unstable-2018.12.15";
```
https://nixos.org/nixpkgs/manual/#sec-package-naming

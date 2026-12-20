From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nix-kernel: fix version
Date: Sun, 20 Dec 2026 02:13:00 +0000
Message-ID: <604880.rc4990966515@nixpkgs.nixlore.dev>
In-Reply-To: <604880.patch.bc41873b362a@nixpkgs.nixlore.dev>
References: <604880@nixpkgs.nixlore.dev> <604880.patch.bc41873b362a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604880#discussion_r4990966515
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220021300.9vYy88odWeaextiKwKQnaShaa38At3Vz0IshwXtGpOg@z>

> diff --git a/pkgs/development/python-modules/nix-kernel/default.nix b/pkgs/development/python-modules/nix-kernel/default.nix
> @@ -11,7 +11,7 @@
>  
>  buildPythonPackage {
>    pname = "nix-kernel";
> -  version = "unstable-2020-04-26";
> +  version = "0-unstable-2020-04-26";

```suggestion
  version = "0-unstable-2020-05-27";
```

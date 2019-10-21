From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clfft: init at 2.12.2
Date: Mon, 21 Oct 2019 06:42:00 +0000
Message-ID: <71494.rc336856437@nixpkgs.nixlore.dev>
In-Reply-To: <71494.patch.5feacc97108f@nixpkgs.nixlore.dev>
References: <71494@nixpkgs.nixlore.dev> <71494.patch.5feacc97108f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71494#discussion_r336856437
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10607,6 +10607,8 @@ in
>  
>    clearsilver = callPackage ../development/libraries/clearsilver { };
>  
> +  clFFT = callPackage ../development/libraries/clFFT { };

```suggestion
  clfft = callPackage ../development/libraries/clfft { };
```
As per manual guidelines https://nixos.org/nixpkgs/manual/#sec-package-naming and https://nixos.org/nixpkgs/manual/#sec-organisation

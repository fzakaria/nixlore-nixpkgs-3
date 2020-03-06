From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_zsh-powerlevel10k:_v1.2.0_=E2=86=92_v1.3.0?=
Date: Fri, 06 Mar 2020 23:31:57 +0000
Message-ID: <81934.rc389192906@nixpkgs.nixlore.dev>
In-Reply-To: <81934.r370686703@nixpkgs.nixlore.dev>
References: <81934@nixpkgs.nixlore.dev> <81934.r370686703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81934#discussion_r389192906
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nrfutil/default.nix b/pkgs/development/python-modules/nrfutil/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    pc-ble-driver-py
> +    protobuf
> +    pyserial
> +    pyyaml
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/NordicSemiconductor/pc-nrfutil;

```suggestion
    homepage = "https://github.com/NordicSemiconductor/pc-nrfutil";
```

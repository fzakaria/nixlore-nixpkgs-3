From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] linuxkit-builder
Date: Sat, 05 Jun 2021 19:34:29 +0000
Message-ID: <29628.rc646027618@nixpkgs.nixlore.dev>
In-Reply-To: <29628.patch.464709c48026@nixpkgs.nixlore.dev>
References: <29628@nixpkgs.nixlore.dev> <29628.patch.464709c48026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628#discussion_r646027618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/vpnkit/default.nix b/pkgs/applications/virtualization/vpnkit/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  sourceRoot = ".";
> +
> +  installPhase = ''
> +    APP=$out/Applications/VPNKit/
> +    mkdir -p $APP
> +    mkdir -p $out/bin

```suggestion
    mkdir -p $APP $out/bin
```

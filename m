From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel: enable automatic cpu hotplug support
Date: Tue, 23 Jul 2019 05:57:03 +0000
Message-ID: <65273.rc306139052@nixpkgs.nixlore.dev>
In-Reply-To: <65273.patch.3d1905e3f5d8@nixpkgs.nixlore.dev>
References: <65273@nixpkgs.nixlore.dev> <65273.patch.3d1905e3f5d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65273#discussion_r306139052
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -701,9 +701,11 @@ let
>      } // optionalAttrs (stdenv.hostPlatform.system == "x86_64-linux" || stdenv.hostPlatform.system == "aarch64-linux") {
>        # Enable memory hotplug support

```suggestion
      # Enable CPU/memory hotplug support
```

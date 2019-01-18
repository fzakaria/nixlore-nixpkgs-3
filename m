From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable memory hotplug support
Date: Fri, 18 Jan 2019 13:13:13 +0000
Message-ID: <54095.rc249037440@nixpkgs.nixlore.dev>
In-Reply-To: <54095.patch.e63414078a7d@nixpkgs.nixlore.dev>
References: <54095@nixpkgs.nixlore.dev> <54095.patch.e63414078a7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54095#discussion_r249037440
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -686,6 +686,13 @@ let
>        HOTPLUG_PCI_ACPI = yes; # PCI hotplug using ACPI
>        HOTPLUG_PCI_PCIE = yes; # PCI-Expresscard hotplug support
>  
> +      # Enable memory hotplug support

please add a bit more context; Eg: useful for VMware and enterprise hardware

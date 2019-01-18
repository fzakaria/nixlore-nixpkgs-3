From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable memory hotplug support
Date: Fri, 18 Jan 2019 13:18:25 +0000
Message-ID: <54095.rc249038827@nixpkgs.nixlore.dev>
In-Reply-To: <54095.rc249037440@nixpkgs.nixlore.dev>
References: <54095@nixpkgs.nixlore.dev> <54095.rc249037440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54095#discussion_r249038827
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -686,6 +686,13 @@ let
>        HOTPLUG_PCI_ACPI = yes; # PCI hotplug using ACPI
>        HOTPLUG_PCI_PCIE = yes; # PCI-Expresscard hotplug support
>  
> +      # Enable memory hotplug support

@zimbatm Sure thing. Please let me know if you find this new comment sufficient.

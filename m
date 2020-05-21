From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation: add vmware-image
Date: Thu, 21 May 2020 15:44:00 +0000
Message-ID: <88474.c632166672@nixpkgs.nixlore.dev>
In-Reply-To: <88474@nixpkgs.nixlore.dev>
References: <88474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88474#issuecomment-632166672
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error rebuild system:
```
building Nix...
building the system configuration...
error: The option `fileSystems./.fsType' has conflicting definitions, in `/home/user/works/src-nix/nixpkgs/nixos/modules/virtualisation/vmware-image.nix' and `/etc/nixos/local/hardware/hdd.nix'.
(use '--show-trace' to show detailed location information)
```

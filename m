From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox kernel driver fail to build
Date: Sun, 08 Dec 2019 17:53:30 +0000
Message-ID: <74916.c562974383@nixpkgs.nixlore.dev>
In-Reply-To: <74916@nixpkgs.nixlore.dev>
References: <74916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74916#issuecomment-562974383
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a work around for this?

I've tried using an pinned older commit but getting an error of:
```
 sudo nixos-rebuild switch
building Nix...
building the system configuration...
error: assertion failed at /nix/store/0272yl38a4mc20i2a5078m85bldipbjm-source/pkgs/os-specific/linux/prl-tools/default.nix:9:1
(use '--show-trace' to show detailed location information)
```

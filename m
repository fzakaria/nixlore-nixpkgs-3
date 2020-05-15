From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix broken AlpineLinux repo links
Date: Fri, 15 May 2020 15:08:36 +0000
Message-ID: <87892.c629289275@nixpkgs.nixlore.dev>
In-Reply-To: <87892@nixpkgs.nixlore.dev>
References: <87892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87892#issuecomment-629289275
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a general problem:

```console
$ ag 'https://git.alpinelinux.org/cgit/aports' -l
pkgs/tools/networking/vde2/default.nix
pkgs/tools/misc/figlet/default.nix
pkgs/servers/monitoring/net-snmp/default.nix
pkgs/applications/misc/xterm/default.nix
pkgs/os-specific/linux/powertop/default.nix
pkgs/os-specific/linux/pam/default.nix
pkgs/os-specific/linux/lvm2/default.nix
pkgs/os-specific/linux/apparmor/default.nix
pkgs/os-specific/linux/musl/default.nix
pkgs/development/libraries/gamin/default.nix
pkgs/development/libraries/libexecinfo/default.nix
pkgs/shells/tcsh/default.nix
```

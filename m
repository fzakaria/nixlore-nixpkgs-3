From: "stelcodes" <stelcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing WiFi driver while installing NixOS 16.03 on my Mac Mini 7,1
Date: Wed, 27 Jan 2021 23:23:09 +0000
Message-ID: <15162.c768643959@nixpkgs.nixlore.dev>
In-Reply-To: <15162@nixpkgs.nixlore.dev>
References: <15162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15162#issuecomment-768643959
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else trying to install nixOS on their Macs, it seems like I'm not able to build my own images on x86_Darwin. Getting this:
```
error: Package ‘syslinux-unstable-20190207’ in /Users/stel/Code/nixpkgs/pkgs/os-specific/linux/syslinux/default.nix:96 is not supported on ‘x86_64-darwin’, refusing to evaluate.
```

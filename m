From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When /boot is full, system rebuilds fail
Date: Thu, 01 Jun 2017 01:35:06 +0000
Message-ID: <23926.c305364237@nixpkgs.nixlore.dev>
In-Reply-To: <23926@nixpkgs.nixlore.dev>
References: <23926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-305364237
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for systemd-boot, its this script: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py

it still runs the same way, via nixos-rebuild switch/boot

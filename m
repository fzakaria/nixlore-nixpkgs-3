From: "maxdevjs" <maxdevjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub efi fails on latest nixos-unstable
Date: Sat, 27 Jun 2020 02:25:16 +0000
Message-ID: <61718.c650475347@nixpkgs.nixlore.dev>
In-Reply-To: <61718@nixpkgs.nixlore.dev>
References: <61718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61718#issuecomment-650475347
X-GitHub-Login: maxdevjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I got this upgrading to `20.03`. I tried a couple times following @lheckemann [steps](https://github.com/NixOS/nixpkgs/issues/61718#issuecomment-619375653):

- boot the installation ISO
- mount the filesystems
- run `nixos-install`

with no success until I removed the content of `/boot`(recreating it anew).

Does this kind of error happen also in `unstable` channels or it is solved there?

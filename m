From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: update default to use grub for UEFI as well
Date: Sun, 18 Sep 2016 18:39:59 +0000
Message-ID: <18731.c247865191@nixpkgs.nixlore.dev>
In-Reply-To: <18731@nixpkgs.nixlore.dev>
References: <18731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18731#issuecomment-247865191
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Use gdisk rather than fdisk to partition your disk.

This sentence can be removed from the documentation. The `fdisk` tool supports GPT too, so `gdisk` is not necessary. There's no reason to recommend a particular partitioning tool: `fdisk`, `cfdisk`, `gdisk`, `cgdisk`, and `parted` all support GPT.

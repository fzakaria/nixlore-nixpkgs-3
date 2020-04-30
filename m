From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslinux: add uefi support
Date: Thu, 30 Apr 2020 14:46:41 +0000
Message-ID: <85094.c621900359@nixpkgs.nixlore.dev>
In-Reply-To: <85094@nixpkgs.nixlore.dev>
References: <85094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85094#issuecomment-621900359
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Understandable. I dropped that commit, so now this only adds UEFI support, as it works on upstream syslinux.

This means you can boot into syslinux from UEFI and start a Linux kernel with it, but cannot execute any other UEFI binaries (like an EFI Shell) from it.

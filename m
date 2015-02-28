From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Sat, 28 Feb 2015 16:18:03 +0000
Message-ID: <4678.c76532547@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-76532547
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@geerds Great! Legacy and UEFI on x64 seem covered.

Also, I want to revert the memory-test from memtest86 back to memtest86+. Once #6593 is merged I can make use of it in this PR and integrate memtest86+ into the bootmenu again.

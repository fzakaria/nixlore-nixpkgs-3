From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Tue, 17 Feb 2015 23:01:25 +0000
Message-ID: <4678.c74774221@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-74774221
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the image @lethalman posted doesn't work here either. The difference between mine and his is minimal vs graphical, but more importantly @lethalman merged from the latest nixpkgs/master and mine is based on an older nixpkgs/master. I'm guessing something is wrong there that messes things up. Probably also the same issue as #6265 as the error message I get is the same as @lethalman posted there.

It's also strange that I cannot reproduce this UEFI problem with Qemu. But let's keep the UEFI problem in the #6265.

From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Wed, 14 Jan 2015 17:26:01 +0000
Message-ID: <4678.c69954511@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-69954511
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very busy atm, but the todo list is:
- [x] Use a common option for the bootloader timeout across all the bootloaders (including gummiboot). The timeout can be null or a number of seconds. #5772
- [ ] Add a memtest check like for the grub loader, make it as common as possible with other bootloaders

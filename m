From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Mon, 02 Mar 2015 16:38:00 +0000
Message-ID: <4678.c76746438@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-76746438
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @vcunat.

While looking for memtest related issues I came across #1562. Apparently memtest can have parameters. I missed that, so that's added in the last commit. Tested it by creating a custom ISO, seems to work fine. It doesn't affect the default ISOs though. EDIT: (it also shouldn't affect the tests)

From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Thu, 06 Nov 2014 19:33:50 +0000
Message-ID: <4678.c62037230@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-62037230
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I haven't been able to get Unetbootin to work with the image as well. I don't know exactly what Unetbootin is doing with the bootloader, but I get a blank screen (I think this is because syslinux can't find the disk or configuration file). I'll give this another try tomorrow.

From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Mon, 27 Oct 2014 13:21:08 +0000
Message-ID: <4678.c60590706@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-60590706
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MP2E Sounds good. I guess it's also the most used setup for the ISO.
@edolstra @lethalman `boot.entries` does sound nice. Same goes for Gummiboot, which is now also handled separately.
I do agree with @lethalman that releasing a version soonish is better than waiting for the abstraction. Most people won't be generating ISOs with their own boot entries anyway (other distros have no support for this at all). While working on this I've seen two instances where people had trouble with UnetBootin on IRC, so a fix soon is highly preferable I think.

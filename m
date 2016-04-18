From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] installer: simple PXE bootable NixOS installer
Date: Mon, 18 Apr 2016 19:46:52 +0000
Message-ID: <14740.c211547767@nixpkgs.nixlore.dev>
In-Reply-To: <14740@nixpkgs.nixlore.dev>
References: <14740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14740#issuecomment-211547767
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overal this looks good. I still need to give this a try on physical hardware. Once my laptop is in proper condition again I'll do a test.

Has anyone else tested this on physical machine yet?

Also, it might be nice to eventually add an module for iPXE over dhcp with nixos installer too (probably not in this PR). Similar to what @ehmry mentioned [here](https://github.com/NixOS/nixpkgs/issues/2100#issuecomment-157096584).

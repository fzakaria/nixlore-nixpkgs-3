From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Tue, 04 Nov 2014 13:00:51 +0000
Message-ID: <4678.c61635966@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-61635966
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm testing the current image on my mac and it boots automatically (with
the workaround in #4828), however it doesn't pass to stage 2 because it
can't mount the squashimage.

On Tue Nov 04 2014 at 1:58:52 PM lethalman notifications@github.com wrote:

> Cannot run tests on this machine sorry :( Adding TIMEOUT 50 to the
> isolinux config should suffice. To make it configurable we could use a
> boot.isolinux.timeout I guess?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-61635741.

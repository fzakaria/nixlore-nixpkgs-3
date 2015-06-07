From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot messages no longer shown during boot
Date: Sun, 07 Jun 2015 09:43:12 +0000
Message-ID: <8139.c109730164@nixpkgs.nixlore.dev>
In-Reply-To: <8139@nixpkgs.nixlore.dev>
References: <8139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8139#issuecomment-109730164
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah we need a way go make grub ignore trying to load efi modules for
non-efi systems at boot time.

On Sun, Jun 7, 2015, 01:41 Vladimír Čunát notifications@github.com wrote:

> @wkennington https://github.com/wkennington: true, #8173
> https://github.com/NixOS/nixpkgs/pull/8173 fixes the issue for me
> (except for the grub messages about modules not found, but that seems a
> trifle).
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/8139#issuecomment-109722355.

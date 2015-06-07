From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot messages no longer shown during boot
Date: Sun, 07 Jun 2015 07:23:20 +0000
Message-ID: <8139.c109708739@nixpkgs.nixlore.dev>
In-Reply-To: <8139@nixpkgs.nixlore.dev>
References: <8139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8139#issuecomment-109708739
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still the case even after the kernel config changes in #8173. I'm
going to merge that soon which fixes this issue.

On Sun, Jun 7, 2015, 00:17 Vladimír Čunát notifications@github.com wrote:

> I confirm both issues on legacy bios, i.e. the grub screen is shown until
> X starts, and text-mode console doesn't appear (it's unusable even after X
> starts), and grub complains about the missing modules.
> 
> Please, be careful about grub changes, as those may be rather difficult to
> roll back.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/8139#issuecomment-109707492.

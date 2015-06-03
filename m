From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot messages no longer shown during boot
Date: Wed, 03 Jun 2015 17:37:14 +0000
Message-ID: <8139.c108539712@nixpkgs.nixlore.dev>
In-Reply-To: <8139@nixpkgs.nixlore.dev>
References: <8139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8139#issuecomment-108539712
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try just getting rid of the efi insmods, and then separately try removing
the gfxpayload=keep. I have a feeling it's the gfx payload.

On Wed, Jun 3, 2015, 03:52 Tuomas Tynkkynen notifications@github.com
wrote:

> Bah, I thought I tried to revert 159fed4
> https://github.com/NixOS/nixpkgs/commit/159fed47bcfab67d36d4959fb3ac952a7ad9128c
> already, but reverting that fixes it on Virtualbox. Still, it sounds weird
> that booting via the 'All configurations' menu and not the default entry
> changes things.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/8139#issuecomment-108296593.

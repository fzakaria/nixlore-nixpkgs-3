From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot messages no longer shown during boot
Date: Sun, 07 Jun 2015 07:17:43 +0000
Message-ID: <8139.c109707492@nixpkgs.nixlore.dev>
In-Reply-To: <8139@nixpkgs.nixlore.dev>
References: <8139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8139#issuecomment-109707492
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm both issues on legacy bios, i.e. the grub screen is shown until X starts, and text-mode console doesn't appear (it's unusable even after X starts!), and grub complains about the missing modules.

Please, be careful about grub changes, as those may be rather difficult to roll back.

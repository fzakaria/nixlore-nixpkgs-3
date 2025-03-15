From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EFI installation using rEFInd
Date: Sat, 15 Mar 2025 14:44:31 +0000
Message-ID: <28642.c2726681641@nixpkgs.nixlore.dev>
In-Reply-To: <28642@nixpkgs.nixlore.dev>
References: <28642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28642#issuecomment-2726681641
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there's still demand for this, one can revive the PR to add a NixOS option for rEFInd. Note that the rEFInd package's maintainer is dropping maintainership (#389919) so rEFInd will soon be unmaintained.

P.S: My PR #388761 is adding a patch to rEFInd to make it build with GNU-EFI 4.0.0, it would be awesome if a rEFInd user can test if it breaks anything.

P.P.S: There's now a NixOS module for Limine so systemd-boot and GRUB are not the only options.

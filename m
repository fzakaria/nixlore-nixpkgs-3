From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "patch-nupkgs: revert patchelf to fix elf corruption"
Date: Sat, 02 Jan 2027 09:01:37 +0000
Message-ID: <610492.c8303281637@nixpkgs.nixlore.dev>
In-Reply-To: <610492@nixpkgs.nixlore.dev>
References: <610492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610492#issuecomment-8303281637
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked building `naps2` with this commit atop the current staging-next branch.

Nit: maybe it's unnecessary to merge to master; we could save by staging or staging-next.

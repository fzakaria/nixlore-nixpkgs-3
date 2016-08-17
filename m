From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Deprecate --install-grub in favor of --install-bootloader for nixos-rebuild
Date: Wed, 17 Aug 2016 23:29:35 +0000
Message-ID: <17774.c240580590@nixpkgs.nixlore.dev>
In-Reply-To: <17774@nixpkgs.nixlore.dev>
References: <17774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17774#issuecomment-240580590
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry-picked the commit and was able to run with `--install-bootloader`. Everything seemed okay, but I didn't do any rigorous testing.

In the manual changes, maybe give a hint for where the "relevant options" are in the options tree.

Thanks for the fix.

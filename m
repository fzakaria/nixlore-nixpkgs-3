From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grsecurity: add GRKERNSEC_DENYUSB option (disabled by default)
Date: Wed, 12 Nov 2014 05:28:37 +0000
Message-ID: <4938.c62672327@nixpkgs.nixlore.dev>
In-Reply-To: <4938@nixpkgs.nixlore.dev>
References: <4938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4938#issuecomment-62672327
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that this option should be added and be disabled by default.

However, shouldn't a new config option be added as well to the grsecurity module in `nixos/modules/security/grsecurity.nix`, like it exists for the other options?

Basic documentation for this option would then end up in the man page for `configuration.nix`.

Additionally, I agree that the following wiki page should be overhauled, since it's outdated (for example, it doesn't mention the grsecurity module): https://nixos.org/wiki/Hardened_NixOS

However, that is a separate issue and should not be a pre-condition for this PR to be merged.

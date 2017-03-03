From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gVim does not recognise dead keys (for accents and diacritics)
Date: Fri, 03 Mar 2017 22:11:10 +0000
Message-ID: <23442.c284084323@nixpkgs.nixlore.dev>
In-Reply-To: <23442@nixpkgs.nixlore.dev>
References: <23442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23442#issuecomment-284084323
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, i thought that root had its own profile `/nix/var/nix/profiles/per-user/root/`, which was different from system profile `/nix/var/nix/profiles/system/`, and that system profile was configured exclusively through `/etc/nixos/configuration.nix`.  Apparently i was confused.  Thanks for the explanation.

I am preparing yet another bug report ;).

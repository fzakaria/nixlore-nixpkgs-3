From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gVim does not recognise dead keys (for accents and diacritics)
Date: Fri, 03 Mar 2017 15:27:43 +0000
Message-ID: <23442.c283983574@nixpkgs.nixlore.dev>
In-Reply-To: <23442@nixpkgs.nixlore.dev>
References: <23442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23442#issuecomment-283983574
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a (split) output of `echo $PATH`:
```
/nix/store/98n4fjyq6pjavrxpizxnmxn1k6bv6jnz-unzip-6.0/bin:
/nix/store/7w1pp05fzjn6xi91m2vndfp2dg0yk7f0-glib-2.48.2-dev/bin:
/home/alexey/bin:
/var/setuid-wrappers:
/home/alexey/.nix-profile/bin:
/home/alexey/.nix-profile/sbin:
/home/alexey/.nix-profile/lib/kde4/libexec:
/nix/var/nix/profiles/default/bin:
/nix/var/nix/profiles/default/sbin:
/nix/var/nix/profiles/default/lib/kde4/libexec:
/run/current-system/sw/bin:
/run/current-system/sw/sbin:
/run/current-system/sw/lib/kde4/libexec
```

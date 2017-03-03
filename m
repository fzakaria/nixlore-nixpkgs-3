From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gVim does not recognise dead keys (for accents and diacritics)
Date: Fri, 03 Mar 2017 15:13:24 +0000
Message-ID: <23442.c283979624@nixpkgs.nixlore.dev>
In-Reply-To: <23442@nixpkgs.nixlore.dev>
References: <23442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23442#issuecomment-283979624
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is weird: it turns out that the vim i was using in my user account was `vim_configurable` installed imperatively (`nix-env -i`) by the root.  So much for individual user profiles.

I removed it from root account (it became inaccessible in user account), reinstalled in user account, but nothing changed -- dead keys do not work.

Any ideas what to test to debug this?

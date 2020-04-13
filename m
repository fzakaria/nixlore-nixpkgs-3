From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[20.03]_gpgconf_=E2=80=93_gpg-agent.conf_not_respected?=
Date: Mon, 13 Apr 2020 00:07:50 +0000
Message-ID: <81784.c612696224@nixpkgs.nixlore.dev>
In-Reply-To: <81784@nixpkgs.nixlore.dev>
References: <81784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81784#issuecomment-612696224
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @flokli, thank you so much for looking into this for me! I have just tested again now, and for whatever reason my system appears to be working now.

Previously, `gpgconf` was showing options that weren't in my `gpg-agent.conf`. But now, I can set my `gpg-agent.conf` and `gpgconf --list-options gpg-agent` immediately returns the correct values. Moreover I have double-checked with low TTL values and upon reloading the `systemctl` unit, I can see that those values are being respected.

Thank you especially for providing the exact commands you used to debug this; it's useful to have those at hand when I'm trying to follow along.

Everything looks good now. Closing. :)

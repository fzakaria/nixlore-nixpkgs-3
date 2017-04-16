From: "fmthoma" <fmthoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Started udev Wait for Complete Device Initialization (NixOS 17.03)
Date: Sun, 16 Apr 2017 10:37:16 +0000
Message-ID: <23729.c294345009@nixpkgs.nixlore.dev>
In-Reply-To: <23729@nixpkgs.nixlore.dev>
References: <23729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23729#issuecomment-294345009
X-GitHub-Login: fmthoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, I experienced the same problem with `systemd-udev-settle` on my Thinkpad T460s, and it was also fixed by blacklisting the `mei_wdt` kernel module.

@Zimmi48 one request though: Could you somehow add »systemd-udev-settle« and/or »Started udev Wait for Complete Device Initialization« in the issue title, so this is easier to find? (Took me several hours of googling and trying to mask `systemd-udev-settle`, until I found this).

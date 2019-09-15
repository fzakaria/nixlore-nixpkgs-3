From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard works in BIOS but not anywhere else
Date: Sun, 15 Sep 2019 08:36:31 +0000
Message-ID: <65630.c531546402@nixpkgs.nixlore.dev>
In-Reply-To: <65630@nixpkgs.nixlore.dev>
References: <65630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65630#issuecomment-531546402
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm observing a very similar issue on my Thinkpad s230u. The keyboard, touchpad and trackpoint cease to work after using either the touchpad or the trackpoint. Those devices disappear from the list returned by `xinput`.

The symptoms only appear roughly 80% of the time. Using an external USB keyboard and mouse works fine.

The same thing happens with a fresh Debian live with kernel 4.20 and NixOS with kernel 4.19.
This problem appeared somewhat recently, one or three months ago on NixOS.

From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File System / SSD Failures on Lenovo X250 (not kernel, not hardware)
Date: Wed, 02 Dec 2015 18:03:35 +0000
Message-ID: <11276.c161382486@nixpkgs.nixlore.dev>
In-Reply-To: <11276@nixpkgs.nixlore.dev>
References: <11276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11276#issuecomment-161382486
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did verify that 'noncq' is reflected in dmesg when specified on the Grub command line.

I do have the latest firmware on the Samsung drive as I just flashed it last night before my most recent attempts to use it. It didn't make any difference. 

I've reinstalled Ubuntu 14.04 and will stress-test the machine for a few hours to see if I get any NCQ errors. I believe that version of Ubuntu is running 3.13, so I may upgrade to whichever version of Ubuntu (or maybe Jessie) has a 3.18 or later kernel so the comparison is more relevant.

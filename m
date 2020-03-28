From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy nvidia driver 340 fails to compile with recent linux kernel 5.4
Date: Sat, 28 Mar 2020 07:03:03 +0000
Message-ID: <83492.c605406297@nixpkgs.nixlore.dev>
In-Reply-To: <83492@nixpkgs.nixlore.dev>
References: <83492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83492#issuecomment-605406297
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're switching to 20.03 and not 18.03, I believe.  If the GPU isn't working well, I'd try to gather logs (journalctl and `/var/log/X.0.log`), but I'm afraid I won't be able to help much with it.  It also sounds independent of the original topic.

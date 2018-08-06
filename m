From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to mount a USB-connected Android device
Date: Mon, 06 Aug 2018 09:23:36 +0000
Message-ID: <23186.c410645258@nixpkgs.nixlore.dev>
In-Reply-To: <23186@nixpkgs.nixlore.dev>
References: <23186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23186#issuecomment-410645258
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not work for me. I get a new `/dev/bus/usb/001/014` device but neither mtpfs, jmtpfs, or go-mtpfs can find it. I did enable mtp on the phone end

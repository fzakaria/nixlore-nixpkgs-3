From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to mount a USB-connected Android device
Date: Sun, 26 Feb 2017 07:49:22 +0000
Message-ID: <23186.c282539475@nixpkgs.nixlore.dev>
In-Reply-To: <23186@nixpkgs.nixlore.dev>
References: <23186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23186#issuecomment-282539475
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The only machine I have with a type-C port is running NixOS, so I don't have anything else to test with at the moment. 

I would start by comparing dmesg output for two types of connection.

Also, what device nodes are created? Is anything added in /dev/bus/usb
in the type-C case?

Also, I have just recently observed a faulty cable that would work via
USB2 and fail via USB3, probably because of something wrong done with
USB3-only wires.

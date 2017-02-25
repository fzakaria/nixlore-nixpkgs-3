From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to mount a USB-connected Android device
Date: Sat, 25 Feb 2017 23:09:31 +0000
Message-ID: <23186.c282519342@nixpkgs.nixlore.dev>
In-Reply-To: <23186@nixpkgs.nixlore.dev>
References: <23186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23186#issuecomment-282519342
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, my mistake, this actually does work out of-the-box on NixOS, no configuration needed at all. You don't need to do anything with go-mtpfs, it just automounts.

The problem is that it doesn't work over USB type-C. If I connect the device via an adapter to a type-A port, then it works.

So I'm not sure anymore, is this a bug or not? The only machine I have with a type-C port is running NixOS, so I don't have anything else to test with at the moment.

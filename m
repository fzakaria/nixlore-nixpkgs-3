From: "josteink" <josteink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Tue, 17 Feb 2015 09:12:05 +0000
Message-ID: <4678.c74637380@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-74637380
X-GitHub-Login: josteink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand that modifying the installation medium is kinda a crucial thing and shouldn't be done (too) lightly. I can respect that.

But until this issue is closed people (like me) who want to try NixOS can't, because nobody has CDs anymore and USB just doesn't work.

My understanding is that the reason this pull-request is taking so long time closing, is because you need this fix tested on as wide variety as possible. Then you say "please try to **build** the image in this PR and report in from as many sources as you can".

But I need NixOS running in the first place to build the image, so I can't help testing. See how that works?

I'm sure if someone already running NixOS took it upon them to build a image based on this PR, and then _published it_ somewhere (torrent?) for people like me to try it and report back, the amount of feedback you would get would increase by an order of magnitude. This is dead simple stuff, guys.

Right now you're spending a whole lot of time going nowhere and I think that's a shame, because I really want to try NixOS out on some real hardware.

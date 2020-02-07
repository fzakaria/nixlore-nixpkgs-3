From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Fri, 07 Feb 2020 13:23:29 +0000
Message-ID: <63720.c583387016@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-583387016
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wizeman any output on serial console? Maybe it's a trouble with the framebuffer.

Unfortunately, right now I don't have access to the serial console to check. But either the framebuffer is causing a boot failure in itself or there must also be another failure, because I also can't access the machine over the network, whereas with `linux-rpi` I can.

I'm just surprised nobody on the entire internet has reported whether the mainline 5.5 kernel works on the rpi4 (or at least, I couldn't find any report as of a couple of days ago).

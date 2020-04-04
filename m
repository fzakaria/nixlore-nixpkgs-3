From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ doesn't boot on kernel 5.4.23
Date: Sat, 04 Apr 2020 21:15:00 +0000
Message-ID: <82455.c609090034@nixpkgs.nixlore.dev>
In-Reply-To: <82455@nixpkgs.nixlore.dev>
References: <82455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82455#issuecomment-609090034
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I downloaded the image from hydra mentioned above and tried it in two Rpi3B (non-plus) several times, with oddly different results:

* I tried it with HDMI on an LG projector first, no adapter. The first pi got stuck at "Starting kernel...", the second cut off output right after the same message.
* I flashed the sd card again, and tried the same two Pis first on a Samsung monitor, and then an LG one. All those configurations worked as expected.
* I went back to the LG projector, but used the HDMI cable from the monitors before to exclude that source of errors. Everything worked as expected.
* I went back to the LG projector with the original HDMI cable - and everything still worked as expected.

It's possible the errors were caused flashing the sd card for the first time - I have no idea. I now can't reproduce the error state anymore, it just seems to work on the Rpi3B.

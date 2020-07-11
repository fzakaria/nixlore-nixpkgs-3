From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Sat, 11 Jul 2020 09:39:35 +0000
Message-ID: <63720.c657026529@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-657026529
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to get a second screen to work, I had to add a new line into [boot.loader.raspberrypi.firmwareConfig](https://nixos.org/nixos/options.html#boot.loader.raspberrypi.firmwareConfig)
with the content `max_framebuffers=2`.

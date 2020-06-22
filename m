From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: Fix Raspberry Pi 4 image builder
Date: Mon, 22 Jun 2020 21:37:47 +0000
Message-ID: <78090.c647782423@nixpkgs.nixlore.dev>
In-Reply-To: <78090@nixpkgs.nixlore.dev>
References: <78090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78090#issuecomment-647782423
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build of the image stopped working, but I didn’t get my Raspberri Pi 4
> Model B (armv7l) to accept ssh (I don’t have a mini-HDMI cable here so I
> can’t attach a monitor).

The Raspberry Pi 4 Model B is an aarch64 device, but since you said "(armv7l)" I am assuming this comes from raspios (née Raspbian) which is running on 32 bit. I don't know that you can successfully infect a 32 bit ARM system with an aarch64 NixOS system.

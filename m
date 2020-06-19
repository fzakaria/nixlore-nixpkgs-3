From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Fri, 19 Jun 2020 20:49:56 +0000
Message-ID: <63720.c646855581@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-646855581
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can configure anything for `config.txt` using the [boot.loader.raspberrypi.firmwareconfig](https://nixos.org/nixos/options.html#boot.loader.raspberrypi.firmwareconfig) option. Note that this only applies to **this non-universal raspberry pi 4 specific image**.

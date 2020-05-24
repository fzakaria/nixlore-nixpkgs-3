From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Sun, 24 May 2020 18:09:10 +0000
Message-ID: <63720.c633269453@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-633269453
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@moritzschaefer My configuration.nix is spread over several files, so it isn't the easiest to share, unfortunately. Does your configuration.nix include `<nixpkgs/nixos/modules/installer/cd-dvd/sd-image-raspberrypi4.nix>`, by any chance? That module brings in all the installer features, including the `nixos` user and disabling SSH on boot. If you followed my instructions, you shouldn't need it.

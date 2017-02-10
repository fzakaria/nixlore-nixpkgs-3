From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix/stlink update
Date: Fri, 10 Feb 2017 23:04:52 +0000
Message-ID: <22581.c279090811@nixpkgs.nixlore.dev>
In-Reply-To: <22581@nixpkgs.nixlore.dev>
References: <22581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22581#issuecomment-279090811
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rongcuid: If the udev rules are properly installed by the package (```$out/etc/udev/rules.d/```) you can enable them on your system with ```services.udev.packages = [ thepackage ]``` in ```/etc/nixos/configuration.nix```.

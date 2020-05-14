From: "santicalcagno" <santicalcagno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Thu, 14 May 2020 20:35:53 +0000
Message-ID: <63720.c628873194@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-628873194
X-GitHub-Login: santicalcagno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@caseyhoward yeah, I forgot to add that I ran `nixos-generate-config` and I compared the output of the `configuration.nix` and `hardware-configuration.nix` with the ones that @josephtheengineer posted above. From there I noticed the /boot entry missing as well as the pi-specific bootloader entries that @Gaelan also mentioned. I am now quite certain that his instructions would be enough to get it to work!

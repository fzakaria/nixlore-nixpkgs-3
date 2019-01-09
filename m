From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing: systemd service files are not installed
Date: Wed, 09 Jan 2019 15:25:47 +0000
Message-ID: <53538.c452735738@nixpkgs.nixlore.dev>
In-Reply-To: <53538@nixpkgs.nixlore.dev>
References: <53538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53538#issuecomment-452735738
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because you are supposed to use the [syncthing module](https://nixos.org/nixos/options.html#services.syncthing) provided by NixOS

A bit of relevant documentation : https://nixos.org/nixos/manual/index.html#sec-configuration-file

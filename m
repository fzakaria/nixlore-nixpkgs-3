From: "r-k-b" <r-k-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: workrave: cannot change settings
Date: Tue, 17 Nov 2020 22:40:26 +0000
Message-ID: <56077.c729257193@nixpkgs.nixlore.dev>
In-Reply-To: <56077@nixpkgs.nixlore.dev>
References: <56077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56077#issuecomment-729257193
X-GitHub-Login: r-k-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adding [the line yungcheeze showed](https://github.com/NixOS/nixpkgs/issues/56077#issuecomment-666416779) to my `/etc/nixos/configuration.nix` worked for me. Had to restart the machine, though ― restarting the dbus service is a no-go?

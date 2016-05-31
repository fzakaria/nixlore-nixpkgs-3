From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding a systemd user service for Emacs in NixOS
Date: Tue, 31 May 2016 16:11:08 +0000
Message-ID: <15807.c222738455@nixpkgs.nixlore.dev>
In-Reply-To: <15807@nixpkgs.nixlore.dev>
References: <15807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15807#issuecomment-222738455
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a related note, I use an XDG autostart [file](https://github.com/ttuegel/nixos-config/blob/master/programs/emacs.nix) to start the Emacs daemon. This may be preferable for some people because the environment will be set up correctly, though there are of course other ways to achieve this.

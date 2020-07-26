From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS AMI executes user data on restart
Date: Sun, 26 Jul 2020 22:59:11 +0000
Message-ID: <41826.c664051220@nixpkgs.nixlore.dev>
In-Reply-To: <41826@nixpkgs.nixlore.dev>
References: <41826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41826#issuecomment-664051220
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, but there _is_ a way to control this: you can set `systemd.services.amazon-init.enable = false;` in `configuration.nix`.

Is this documented anywhere?

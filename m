From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update default version of gnupg to 2.1.x
Date: Tue, 22 Mar 2016 15:28:29 +0000
Message-ID: <14012.c199865760@nixpkgs.nixlore.dev>
In-Reply-To: <14012@nixpkgs.nixlore.dev>
References: <14012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14012#issuecomment-199865760
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am no longer using the systemd user service; instead I use [XDG autostart](https://github.com/ttuegel/nixos-config/blob/master/programs/gpg-agent.nix). I strongly recommend against using systemd user services. Most graphical applications behave very poorly if they are not started after the window manager or desktop manager, if present.

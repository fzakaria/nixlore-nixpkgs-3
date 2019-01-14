From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Mon, 14 Jan 2019 14:39:37 +0000
Message-ID: <53843.c454026769@nixpkgs.nixlore.dev>
In-Reply-To: <53843@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#issuecomment-454026769
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `share/wayland-sessions` to lightdm's `sessions-directory`, this won't work with gnome due to duplicate names, but is necessary when having a default session which is only found there. It should also be useful for sway et. al. Slim doesn't seem to support default session.

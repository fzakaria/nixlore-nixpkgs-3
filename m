From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MATE is partially broken
Date: Tue, 11 Feb 2020 15:00:30 +0000
Message-ID: <71427.c584677145@nixpkgs.nixlore.dev>
In-Reply-To: <71427@nixpkgs.nixlore.dev>
References: <71427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71427#issuecomment-584677145
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mate should actually be fixed by using the upstream session in `/nix/store/vs9sh7gjp07cn49pgn8jc12v44w9d40j-mate-session-manager-1.22.1/share/xsessions/mate.desktop` in `services.xserver.displayManager.sessionPackages`.

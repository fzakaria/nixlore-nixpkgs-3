From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome-terminal: init
Date: Mon, 19 Aug 2019 22:37:42 +0000
Message-ID: <66990.c522780557@nixpkgs.nixlore.dev>
In-Reply-To: <66990@nixpkgs.nixlore.dev>
References: <66990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66990#issuecomment-522780557
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is gnome-terminal-server used by something other than GNOME Terminal?

I considered this, and the fact that gnome terminal's server isn't a separate package entirely makes me believe this is unlikely and that we shouldn't support it.

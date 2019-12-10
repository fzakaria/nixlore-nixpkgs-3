From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Tue, 10 Dec 2019 02:55:54 +0000
Message-ID: <53843.c563645244@nixpkgs.nixlore.dev>
In-Reply-To: <53843@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#issuecomment-563645244
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would just remove desktopManager.default and windowManager.default

Yeah, if we're fine breaking some backwards compatibility, that would be ideal.

> We could even make sessionPackage per displayManager.session, which would simplify the modules further.

Not sure I follow, something like `services.xserver.displayManager.session.package`?

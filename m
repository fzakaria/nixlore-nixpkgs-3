From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] get nix-writers into nixpkgs
Date: Wed, 28 Nov 2018 19:56:48 +0000
Message-ID: <49290.c442583430@nixpkgs.nixlore.dev>
In-Reply-To: <49290@nixpkgs.nixlore.dev>
References: <49290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49290#issuecomment-442583430
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are usecases inside of nixpkgs. Having something like services.xserver.windowManager.xmonad.config comes to my mind. I can implement this next. Also a lot of suckless software rely upon recompliation and there is no abstraction inside configuration.nix

About the files ending up twice in the store, does writeScript(Bin) handle this?
I guess, I could extend the writers to take strings or files.

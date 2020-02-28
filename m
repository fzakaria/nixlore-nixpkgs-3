From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: init at 0.4.23
Date: Fri, 28 Feb 2020 15:36:38 +0000
Message-ID: <80402.c592567035@nixpkgs.nixlore.dev>
In-Reply-To: <80402@nixpkgs.nixlore.dev>
References: <80402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80402#issuecomment-592567035
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to say 2 things :
* i discover nix working on appimage, so i quit appimage and now contributing nix.
* appimages doesn't require buildFHSUserEnv , see my example in ./pkgs/applications/networking/p2p/soulseekqt but please better use p7zip method in #75392 , i need to work on unify this alternative later. (appimage is defected by design, all they need is learn nixpkgs).

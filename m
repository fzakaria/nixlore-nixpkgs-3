From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] move texstudio from qt4 to qt5
Date: Tue, 13 Feb 2018 12:05:41 +0000
Message-ID: <34794.c365247716@nixpkgs.nixlore.dev>
In-Reply-To: <34794@nixpkgs.nixlore.dev>
References: <34794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34794#issuecomment-365247716
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not the warning that made the build fail. There are more compile time issues: https://logs.nix.ci/?key=nixos/nixpkgs.34794&attempt_id=6e5953b7-b303-4b14-8a10-0428fa8ccd49

Can you restrict this to x86_64-linux unless you want to investigate further? :-)

@GrahamcOfBorg eval

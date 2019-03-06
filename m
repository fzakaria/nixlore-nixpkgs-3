From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replacement of openssl with libressl with a overlay results in evaluation failures
Date: Wed, 06 Mar 2019 22:32:23 +0000
Message-ID: <56994.c470304166@nixpkgs.nixlore.dev>
In-Reply-To: <56994@nixpkgs.nixlore.dev>
References: <56994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56994#issuecomment-470304166
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caused by this https://github.com/NixOS/nixpkgs/blob/01ad1729214c4bb3ef77551c3744dd0aa3f79181/pkgs/top-level/all-packages.nix#L260-L263

which is done since a1fec8667dce, https://github.com/NixOS/nixpkgs/pull/56067, ping @oxij 

I'm not sure if there's a nice to way solve this

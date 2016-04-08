From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashplayer: 11.2.202.577 -> 11.2.202.616
Date: Fri, 08 Apr 2016 13:55:35 +0000
Message-ID: <14535.c207441808@nixpkgs.nixlore.dev>
In-Reply-To: <14535@nixpkgs.nixlore.dev>
References: <14535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14535#issuecomment-207441808
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, how to build `pkgs.pkgsi686Linux.flashplayer.override { debug = true; }`? I tested with `let debug = true; in` in default.nix.

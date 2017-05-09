From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go compiler is built using clang, but buildGoPackage function then uses gcc, which can clash
Date: Tue, 09 May 2017 04:04:25 +0000
Message-ID: <25626.c300055607@nixpkgs.nixlore.dev>
In-Reply-To: <25626@nixpkgs.nixlore.dev>
References: <25626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25626#issuecomment-300055607
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yet the line https://github.com/NixOS/nixpkgs/blob/19ebff1d95dae17cff81f8e9c133d82827317ed2/pkgs/development/compilers/go/1.8.nix#L137 says `$CC` is cc unless on Darwin.

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgs.overrideWithScope
Date: Tue, 17 Sep 2019 08:58:07 +0000
Message-ID: <44196.c532129202@nixpkgs.nixlore.dev>
In-Reply-To: <44196@nixpkgs.nixlore.dev>
References: <44196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44196#issuecomment-532129202
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A year later and I had another look at this, because I need a way to override the Nix packages set from within itself. 

@nbp, @Ericson2314 and I had a brief discussion last year on IRC as well about this PR
https://logs.nix.samueldr.com/nixos-dev/2018-07-31#1433188;

The main issue I still have is not having a good way to refer to packages in the main set `pkgs`. We need a solution there. @nbp proposed renaming e.g. these packages by prepending `_` or suffixing `'`.

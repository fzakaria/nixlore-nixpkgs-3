From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc-{8.2.2,8.4.2}: fixups mostly for 2-stage cross, musl
Date: Tue, 12 Jun 2018 22:56:08 +0000
Message-ID: <37598.c396760267@nixpkgs.nixlore.dev>
In-Reply-To: <37598@nixpkgs.nixlore.dev>
References: <37598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37598#issuecomment-396760267
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since I put this together for someone on IRC, here's a command for turning hours of CPU time into a musl-based haskell "Hello World":

@dtzWill Fantastic, this worked!

I have uploaded a built nix closure of the GHC built in that process here, so that people who don't want to wait hours to compile GHC can use my binary build:

https://github.com/nh2/nixpkgs/releases/tag/ghc-cross-musl-works

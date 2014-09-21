From: "chrisfarms" <chrisfarms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add cross-compilation support for go compiler
Date: Sun, 21 Sep 2014 10:08:27 +0000
Message-ID: <3603.c56294564@nixpkgs.nixlore.dev>
In-Reply-To: <3603@nixpkgs.nixlore.dev>
References: <3603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3603#issuecomment-56294564
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the `go` package  should just build the cross-compilers by default. Having multiple packages like `goWithCross` is generally something to avoid. It compiles fast and it's useful.

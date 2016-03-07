From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Developing golang in nix. Advise needed
Date: Mon, 07 Mar 2016 16:48:15 +0000
Message-ID: <13670.c193340275@nixpkgs.nixlore.dev>
In-Reply-To: <13670@nixpkgs.nixlore.dev>
References: <13670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13670#issuecomment-193340275
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to do same thing. I got working `nix-build` with my [default.nix](https://github.com/kamilchm/go2nix/blob/master/default.nix) but I can't figure out how to use it with `nix-shell`.
I want to be able to run commands like `go test`, `go build` ... from `nix-shell`.

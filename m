From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-instantiate --strict --eval` not terminating
Date: Mon, 27 Feb 2023 01:23:45 +0000
Message-ID: <21309.c1445537883@nixpkgs.nixlore.dev>
In-Reply-To: <21309@nixpkgs.nixlore.dev>
References: <21309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21309#issuecomment-1445537883
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is going to be fundamentally unresolvable as long as packages include themselves in `passthru` like perl does (https://github.com/NixOS/nixpkgs/blob/5d447a9e7009a116ab1e62dd5599b9272206067f/pkgs/development/interpreters/perl/default.nix#L154-L157)

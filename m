From: "jolmg" <jolmg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't get nokogiri, a rails dependency, to build with bundlerEnv
Date: Fri, 16 Sep 2016 21:19:27 +0000
Message-ID: <18401.c247711783@nixpkgs.nixlore.dev>
In-Reply-To: <18401@nixpkgs.nixlore.dev>
References: <18401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18401#issuecomment-247711783
X-GitHub-Login: jolmg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `nix-build` gives me the same error as the one in the OP, where I'm using `bundlerEnv`. Running `(import ./default.nix).unpackPhase` in `nix-repl` using the `default.nix` with the `buildRubyGem` in the previous comment, does give me [the correct `unpackPhase`](https://github.com/NixOS/nixpkgs/blob/release-16.03/pkgs/development/interpreters/ruby/build-ruby-gem/default.nix#L100).

Am I misunderstanding something about `nix-shell`, or is this another bug?

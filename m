From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Somewhat saner cross-compiling through bootstrapping
Date: Wed, 18 Jan 2017 15:48:25 +0000
Message-ID: <21915.c273512388@nixpkgs.nixlore.dev>
In-Reply-To: <21915@nixpkgs.nixlore.dev>
References: <21915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21915#issuecomment-273512388
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, got lucky and the channel bumped. But my change from the first commit introduces some sort of infinite loop into the tester (too many recurse from derivations?). I'd love to get a stack overflow with a nix backtrace, but I get neither unfortunately.

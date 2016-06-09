From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad: add package
Date: Thu, 09 Jun 2016 10:30:37 +0000
Message-ID: <16073.c224857790@nixpkgs.nixlore.dev>
In-Reply-To: <16073@nixpkgs.nixlore.dev>
References: <16073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16073#issuecomment-224857790
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know, right! Last year if I needed a `go` package I would just add it to my own fork of `nixpkgs`. In the expressions I would simply clone the repo, checkout the particular version I wanted and then `go build` or whatever it took to build the package.

When you are busy with other things, chasing down dependencies of a package which can be done with the language's package manager doesn't sound like the smartest use of your time.

Still on `nomad` do you happen to have a module for it ready? I've just started evaluating it and I'm planning to write a module for it if you don't already have it.

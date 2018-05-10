From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: hydra: enable darwin build on 2017-11-21
Date: Thu, 10 May 2018 11:20:26 +0000
Message-ID: <33985.c388026139@nixpkgs.nixlore.dev>
In-Reply-To: <33985@nixpkgs.nixlore.dev>
References: <33985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33985#issuecomment-388026139
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to close this PR, since it's not going to happen anytime soon. However, i've updated the branch to pass the nix evaluation, but currently it fails because the perl package `DevelCheckCompiler` fails to find a C99 compiler. `DevelCheckCompiler` is a transitive dependency of `Mouse` which is used by the `Catalyst` MVC Framework. It's kind of a desperate work in Perl-Land :(
Feel free to pick this up.

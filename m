From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam-packages: add erlang_nox
Date: Fri, 01 Mar 2019 09:14:15 +0000
Message-ID: <54928.c468597435@nixpkgs.nixlore.dev>
In-Reply-To: <54928@nixpkgs.nixlore.dev>
References: <54928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54928#issuecomment-468597435
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi I'm also interested in using the `erlang_nox` version.
I'm currently using `elixir = pkgs.beam.packages.erlangR21.elixir_1_8;`.
But with your version I think I'm not able to use `erlangRxx_nox` - only the default version (currently erlangR20).

So I think the solution would be to just use `elixir = (pkgs.beam.packagesWith pkgs.beam.interpreters.erlangR21_nox).elixir_1_8;` in my case.
Which would make this PR obsolete?

But I'm far away of an Nix expert, so just my thoughts.

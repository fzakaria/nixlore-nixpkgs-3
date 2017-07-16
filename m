From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oraclejdk8: armv7l support
Date: Sun, 16 Jul 2017 11:37:58 +0000
Message-ID: <27419.c315603344@nixpkgs.nixlore.dev>
In-Reply-To: <27419@nixpkgs.nixlore.dev>
References: <27419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27419#issuecomment-315603344
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you get that result by running something like `NIX_PATH=nixpkgs=. nix-shell -p nox --run "nox-review wip --against HEAD^"`? I'm getting a different, unrelated error on package `leksah`.

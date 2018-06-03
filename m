From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/configuration-ghc-8.4.x: bugfix - hoopl is still a core library
Date: Sun, 03 Jun 2018 09:52:28 +0000
Message-ID: <41333.r125389777@nixpkgs.nixlore.dev>
In-Reply-To: <41333@nixpkgs.nixlore.dev>
References: <41333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41333#pullrequestreview-125389777
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

~~~
$ nix-shell --run "ghc-pkg list hoopl" -p haskell.compiler.ghc843
/nix/store/alr3m7ya6qi0yr1zscs6fyxh14d0mda3-ghc-8.4.3/lib/ghc-8.4.3/package.conf.d
    (no packages)
~~~

It doesn't look like a core library to me.

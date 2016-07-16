From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Haskell] Handle custom setup dependencies
Date: Sat, 16 Jul 2016 15:19:25 +0000
Message-ID: <16998.c233135205@nixpkgs.nixlore.dev>
In-Reply-To: <16998@nixpkgs.nixlore.dev>
References: <16998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16998#issuecomment-233135205
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Cabal only makes it possible to express a non-Haskell dependency at library level, we could assume `compileBuildDriverPhase` always has the same pkgconfig dependencies as the library... or we can sparingly add exception rules as you just did for `gi-cairo`.

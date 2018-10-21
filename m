From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndn-cpp: new pkg
Date: Sun, 21 Oct 2018 00:13:45 +0000
Message-ID: <48760.c431627914@nixpkgs.nixlore.dev>
In-Reply-To: <48760@nixpkgs.nixlore.dev>
References: <48760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48760#issuecomment-431627914
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good! You could add the optional dependencies as well, they're described [here](https://github.com/named-data/ndn-cpp/blob/master/INSTALL.md).

If you think they bloat the package too much you could make them optional like it's done [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/tinyfugue/default.nix) with a dependency on OpenSSL.

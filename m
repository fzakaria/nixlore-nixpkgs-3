From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mesa: 0.8.6 -> unstable-2019-12-09
Date: Mon, 16 Dec 2019 17:05:08 +0000
Message-ID: <75750.c566151083@nixpkgs.nixlore.dev>
In-Reply-To: <75750@nixpkgs.nixlore.dev>
References: <75750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75750#issuecomment-566151083
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's a bit of a hack, but I do
```
nix-shell --pure -p "with import ./nixpkgs {}; python3Packages.mesa"
```
that way, there's only one package, and it doesn't collide with the other packages that were built

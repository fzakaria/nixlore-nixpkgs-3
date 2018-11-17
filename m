From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx NixOS module: generated configuration has many superfluous newlines
Date: Sat, 17 Nov 2018 00:52:27 +0000
Message-ID: <34377.c439571827@nixpkgs.nixlore.dev>
In-Reply-To: <34377@nixpkgs.nixlore.dev>
References: <34377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34377#issuecomment-439571827
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For my https://github.com/NixOS/nixpkgs/pull/45470 I implemented a `config` variable having some Nix type (some combination of attrsets and lists), which then gets turned into the config string. Due to it being generated like this, the formatting of the config file has improved a lot: [old](https://gist.github.com/b4e25b6a3c8d39a49a11029d1063da31) [new](https://gist.github.com/51dfc0e24b2bc8d14a7d7ae576d3f35b)

The same could be done for postgresql.

From: "boxofrox" <boxofrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] platformio: 4.0.3 -> 4.1.0
Date: Thu, 02 Jan 2020 21:07:42 +0000
Message-ID: <76742.c570349621@nixpkgs.nixlore.dev>
In-Reply-To: <76742@nixpkgs.nixlore.dev>
References: <76742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76742#issuecomment-570349621
X-GitHub-Login: boxofrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found it.  python-tox v3.14.2 upgraded its dependency on `importlib-metadata` to v1.1.0 \[[1](https://github.com/tox-dev/tox/commit/b4c4625ff3d7474c409f0e756b479dcd1c30d4f0)\].

~I'm new to nixpkgs development.  Do we update the `python{27,37}Packages.importlib-metadata` from v0.23 to v1.1.0 to resolve the error?~  Appears to be resolved in staging-next by #76059.

\[1\]: https://github.com/tox-dev/tox/commit/b4c4625ff3d7474c409f0e756b479dcd1c30d4f0

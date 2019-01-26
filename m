From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update gambit and gerbil from upstream
Date: Sat, 26 Jan 2019 23:35:03 +0000
Message-ID: <54632.c457875456@nixpkgs.nixlore.dev>
In-Reply-To: <54632@nixpkgs.nixlore.dev>
References: <54632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54632#issuecomment-457875456
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build gerbil gambit gerbil-unstable gambit-unstable

@grahamc nothing too strange: the gerbil file (where there is a single maintainer) got changed, the gambit package definition didn't really — only the source-tarball definition files did. This is probably similar enough to `all-packages.nix` situation for ofborg not to mention me.

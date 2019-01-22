From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks: support more commands: pack/build
Date: Tue, 22 Jan 2019 07:38:42 +0000
Message-ID: <54454.c456299537@nixpkgs.nixlore.dev>
In-Reply-To: <54454@nixpkgs.nixlore.dev>
References: <54454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54454#issuecomment-456299537
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks fine. Feel free to add yourself as luarocks maintainer. I am OK with adding luarocks-nix, but I think it is better to have `rev` and `sha256` in an expression under `luarocks/` (maybe have `luarocks-nix.nix` that accepts `luarocks` argument and overrides it), not in `all-packages.nix`

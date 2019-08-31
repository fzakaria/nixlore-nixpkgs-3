From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Lua: consolidate setup hooks
Date: Sat, 31 Aug 2019 20:00:07 +0000
Message-ID: <67239.c526861267@nixpkgs.nixlore.dev>
In-Reply-To: <67239@nixpkgs.nixlore.dev>
References: <67239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67239#issuecomment-526861267
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this patches Lua packages in nix-shell are broken (without manual `export` of `LUA_PATH` and `LUA_CPATH`). @teto / @vcunat can you merge this?

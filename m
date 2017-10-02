From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically generate LUA_PATH
Date: Mon, 02 Oct 2017 07:54:16 +0000
Message-ID: <29957.c333464268@nixpkgs.nixlore.dev>
In-Reply-To: <29957@nixpkgs.nixlore.dev>
References: <29957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29957#issuecomment-333464268
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-repl tells me that lua is in lua52Packages.cjson.propagatedNativeBuildInputs yet when I do `nix-shell -p lua52Packages.cjson ~/nixpkgs2`, "lua" is not in PATH :'(

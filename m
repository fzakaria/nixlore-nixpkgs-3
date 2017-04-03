From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Derivation inputs determined by another derivation? (metaprogramming question)
Date: Mon, 03 Apr 2017 12:40:39 +0000
Message-ID: <24590.c291130999@nixpkgs.nixlore.dev>
In-Reply-To: <24590@nixpkgs.nixlore.dev>
References: <24590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24590#issuecomment-291130999
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Except `builtins.fetchurl` caches and is hard to force-expire the cache. See https://github.com/NixOS/nix/issues/1223

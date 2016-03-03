From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: requireFile and nix-prefetch-url disagree on where a file should be in the nix store
Date: Thu, 03 Mar 2016 19:45:09 +0000
Message-ID: <13624.c191931533@nixpkgs.nixlore.dev>
In-Reply-To: <13624@nixpkgs.nixlore.dev>
References: <13624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13624#issuecomment-191931533
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ➜  ~  nix-hash --type sha256 --flat --base32 Xcode_7.2.dmg Xcode_7.2.dmg
> 1j12faz6gx0csnhzg5vjny9bl16vby76dqbxhpll748mzfmxs23g
> 1j12faz6gx0csnhzg5vjny9bl16vby76dqbxhpll748mzfmxs23g

From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Sun, 12 Nov 2017 17:54:16 +0000
Message-ID: <31150.c343754570@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-343754570
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to use carnix to generate Nix expressions, you can do that, but you don't have to, you can just update your Nix expressions manually.

If you just want to build things, you don't need any of that.

Another option would be to mirror all of crates.io in Nix somewhere (an overlay?). Anyone willing to do it is welcome to contribute!

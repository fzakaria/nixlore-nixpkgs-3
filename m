From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: Should statically link against jemalloc on OSX
Date: Tue, 11 Jul 2017 21:24:06 +0000
Message-ID: <27223.c314576509@nixpkgs.nixlore.dev>
In-Reply-To: <27223@nixpkgs.nixlore.dev>
References: <27223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27223#issuecomment-314576509
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jamessan @matthewbauer probably best would be to just include the [patch](https://github.com/neovim/neovim/pull/6979.patch) directly from GitHub as Homebrew did it.

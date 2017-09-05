From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do I write a Nix expression for new Lua packages?
Date: Tue, 05 Sep 2017 02:15:55 +0000
Message-ID: <25926.c327054024@nixpkgs.nixlore.dev>
In-Reply-To: <25926@nixpkgs.nixlore.dev>
References: <25926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25926#issuecomment-327054024
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can have a look at https://nixos.org/nixpkgs/manual/#sec-language-lua.
The best solution would be to import luarocks available packages into nixos.

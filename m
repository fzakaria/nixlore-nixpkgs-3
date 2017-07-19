From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Cleanup pkgs/top-level/python-packages.nix
Date: Wed, 19 Jul 2017 12:19:27 +0000
Message-ID: <27497.c316367782@nixpkgs.nixlore.dev>
In-Reply-To: <27497@nixpkgs.nixlore.dev>
References: <27497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27497#issuecomment-316367782
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With some regex magic, it might be possible speed up this work (creating files, remove `with self;`, rewrite fetchurl etc). To bad we have no easy to use library to modify the AST instead.

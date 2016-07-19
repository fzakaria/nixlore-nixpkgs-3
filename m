From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-bitstring: git -> 2.0.4
Date: Tue, 19 Jul 2016 07:43:20 +0000
Message-ID: <17002.c233555636@nixpkgs.nixlore.dev>
In-Reply-To: <17002@nixpkgs.nixlore.dev>
References: <17002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17002#issuecomment-233555636
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please revert.

See #8291. Bitstring-2.0.4 is broken in OCaml-4.02.

So this commit turns a package that cannot be built into a package that can be built but should not be used.

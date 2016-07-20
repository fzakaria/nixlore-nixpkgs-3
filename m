From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-bitstring: git -> 2.0.4
Date: Wed, 20 Jul 2016 19:55:41 +0000
Message-ID: <17002.c234062906@nixpkgs.nixlore.dev>
In-Reply-To: <17002@nixpkgs.nixlore.dev>
References: <17002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17002#issuecomment-234062906
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I'd forgotten that the released version was broken on new OCaml. Using `fetchzip` should be fine for now as a little more stopgap, the only projects I know of using bitstring have announced their intention to move to `ppx_bitstring`, so this really only needs to work a bit longer.

@vbgl Do you want to put up your patch as a PR, or should I do it?

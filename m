From: "dbrgn" <dbrgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tealdeer: 1.2.0 -> 1.3.0
Date: Fri, 28 Feb 2020 14:18:14 +0000
Message-ID: <81226.c592532495@nixpkgs.nixlore.dev>
In-Reply-To: <81226@nixpkgs.nixlore.dev>
References: <81226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81226#issuecomment-592532495
X-GitHub-Login: dbrgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, though, tldr --update still doesn't seem to work for me. Am I alone here?

Could you build tealdeer with `--features logging` and then run with `RUST_LOG=debug`?

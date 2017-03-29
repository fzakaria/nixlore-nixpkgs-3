From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] OCaml Package Updates
Date: Wed, 29 Mar 2017 05:40:47 +0000
Message-ID: <24393.c289988282@nixpkgs.nixlore.dev>
In-Reply-To: <24393@nixpkgs.nixlore.dev>
References: <24393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24393#issuecomment-289988282
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked the `bitstring` update in 750dca50243d6c7e6ddd98165c7e6a0edba180b2.
It seemed that there was no reason to keep version 2.0.4 of `bitstring`, so I dropped it.

Also cherry-picked the `camlzip` update as b4716ea7a2bd666b0c432aca43a2646fcf547b0c, and the `fileutils` one as 03568b327e04ea07faac58a1d3466a537e508a3f, and the `ocamlgraph` one as 3c7b0d37ae68b0db3b14efa079aa36742edb5714, and the `piqi` stuff as 4e47e85005.

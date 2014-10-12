From: "FlorentBecker" <FlorentBecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Optcomp (and probably other camlp4 users) does not compile with ocaml 4.02
Date: Sun, 12 Oct 2014 13:14:18 +0000
Message-ID: <4398.c58797786@nixpkgs.nixlore.dev>
In-Reply-To: <4398@nixpkgs.nixlore.dev>
References: <4398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4398#issuecomment-58797786
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See http://caml.inria.fr/mantis/view.php?id=6605

We will probably need a temporary solution. Is it doable to have a "caml+camlp4" derivation by copying caml and camlp4's files in a common place, and patchelfing them to refer to that common place?

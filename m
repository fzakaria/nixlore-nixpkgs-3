From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix fallout from GCC 7
Date: Sat, 17 Feb 2018 19:46:18 +0000
Message-ID: <31747.c366466528@nixpkgs.nixlore.dev>
In-Reply-To: <31747@nixpkgs.nixlore.dev>
References: <31747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31747#issuecomment-366466528
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might be close to a mergeable state now: https://hydra.nixos.org/eval/1434126?filter=x86_64-linux&compare=1433915&full=  (still waiting for a few thousand builds from aarch64 and darwin)

A large fraction is caused by a lisp wrapper failing, and I've seen the error appear and disappear on master already.

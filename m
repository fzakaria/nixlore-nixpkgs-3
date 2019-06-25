From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64: llvm 7 fails to build on `staging-next`
Date: Tue, 25 Jun 2019 13:49:09 +0000
Message-ID: <56245.c505453390@nixpkgs.nixlore.dev>
In-Reply-To: <56245@nixpkgs.nixlore.dev>
References: <56245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56245#issuecomment-505453390
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still happening repeatedly, at least on Hydra's `packet-c2-large-arm`, [here](https://hydra.nixos.org/build/95375417#tabs-buildsteps) three instances on release-19.03 branch and llvm 7.0.1, [here](https://hydra.nixos.org/build/95139702#tabs-buildsteps) one instance on staging-next branch and llvm 7.1.0.

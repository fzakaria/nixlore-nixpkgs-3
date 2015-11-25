From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collisions with (python?) buildEnv
Date: Wed, 25 Nov 2015 22:13:25 +0000
Message-ID: <11261.c159743435@nixpkgs.nixlore.dev>
In-Reply-To: <11261@nixpkgs.nixlore.dev>
References: <11261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11261#issuecomment-159743435
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Clearly, two different parts depend on different libraries of requests, but I don't know which parts

You can find out by `nix-store -q --graph /nix/store/gsnxjynihklp6ca3k81y7kzidg0cy65z-python-2.7.10-env.drv` (or with `--tree` instead of `--graph`).

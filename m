From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross jobs failing on Hydra
Date: Mon, 30 Jul 2018 00:33:57 +0000
Message-ID: <42407.c408717592@nixpkgs.nixlore.dev>
In-Reply-To: <42407@nixpkgs.nixlore.dev>
References: <42407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42407#issuecomment-408717592
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok thanks for the info. I have removed coreutils mingw here but it is still in release-cross.nix so should probably be removed.

Does anyone know what the issue is with LLVM failures:

https://hydra.nixos.org/build/78560084

?

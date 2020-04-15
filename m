From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-analyzer: 2020-04-06 -> 2020-04-20
Date: Wed, 15 Apr 2020 05:06:36 +0000
Message-ID: <85243.c613818725@nixpkgs.nixlore.dev>
In-Reply-To: <85243@nixpkgs.nixlore.dev>
References: <85243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85243#issuecomment-613818725
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer 
Actually yes, but the generator updates all of them. Only `node-packages-v10.nix` is used by `vscode-extensions.rust-analyzer` and should be updated.
So should I only update v10 packages here?

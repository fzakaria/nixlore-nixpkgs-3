From: "rummik" <rummik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: do not set ZSH prompt to the 'walters' style
Date: Mon, 20 Jul 2020 14:30:52 +0000
Message-ID: <38535.c661076320@nixpkgs.nixlore.dev>
In-Reply-To: <38535@nixpkgs.nixlore.dev>
References: <38535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38535#issuecomment-661076320
X-GitHub-Login: rummik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd still like to see this change implemented, since it's very strange and confusing to have this as a default when ZSH users are likely to set their own PS1 using some other means, and this creates major side effects (which is even noted in the [current promptInit][] default).

[current promptInit]: https://github.com/NixOS/nixpkgs/blob/c24fda6dca0e917363d78f120e7a9017cdaaa2c3/nixos/modules/programs/zsh/zsh.nix#L88-L100

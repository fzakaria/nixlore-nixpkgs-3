From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Store one package per line in nix-support/propagated-*
Date: Sun, 23 Jul 2017 11:59:22 +0000
Message-ID: <27284.c317248145@nixpkgs.nixlore.dev>
In-Reply-To: <27284@nixpkgs.nixlore.dev>
References: <27284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27284#issuecomment-317248145
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`printLines` broke package propagation. Please, revert.
See #27427 for discussion.

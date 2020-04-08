From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rust-analyzer: init at unstable-2020-03-09
Date: Wed, 08 Apr 2020 12:40:58 +0000
Message-ID: <77752.c610935342@nixpkgs.nixlore.dev>
In-Reply-To: <77752@nixpkgs.nixlore.dev>
References: <77752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77752#issuecomment-610935342
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bqv Note that `vscode-extensions.rust-analyzer` references `rust-analyzer.src` but has separated `node-packages.nix`. So the extension may break when someone checkout the commit of `rust-analyzer`, due to outdated `node-packages.nix`.

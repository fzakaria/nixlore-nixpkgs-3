From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rust-analyzer: init at unstable-2020-03-09
Date: Wed, 08 Apr 2020 07:27:51 +0000
Message-ID: <77752.c610797946@nixpkgs.nixlore.dev>
In-Reply-To: <77752@nixpkgs.nixlore.dev>
References: <77752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77752#issuecomment-610797946
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we really need to separate files and commits about `rust-analyzer` and `vscode-extensions.rust-analyzer`? They are always updated together.
Would it be better to move the extension derivation (with `node-packages.nix`) to `pkgs/development/tools/rust/rust-analyzer` and make a single update commit?

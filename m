From: "nox" <nox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbindgen: Disable tests rather than abusing RUSTC_BOOTSTRAP
Date: Wed, 24 Jul 2019 13:44:12 +0000
Message-ID: <65303.c514638133@nixpkgs.nixlore.dev>
In-Reply-To: <65303@nixpkgs.nixlore.dev>
References: <65303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65303#issuecomment-514638133
X-GitHub-Login: nox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `RUSTC_BOOTSTRAP` is already abused elsewhere, and that should probably be fixed too.

https://github.com/NixOS/nixpkgs/blob/fd4a976dc3e86ccc7535ddf1cb227be7d203c03c/pkgs/tools/security/bitwarden_rs/default.nix#L17

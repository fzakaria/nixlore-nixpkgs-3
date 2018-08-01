From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-update: init at 1.5.2
Date: Wed, 01 Aug 2018 23:13:26 +0000
Message-ID: <40575.c409755257@nixpkgs.nixlore.dev>
In-Reply-To: <40575@nixpkgs.nixlore.dev>
References: <40575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40575#issuecomment-409755257
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just rebased it to current master, but I can't see the cause of this build failure on darwin, because curl is via `extraLinkFlags` available, see https://github.com/Gerschtli/nixpkgs/blob/add/cargo-update/pkgs/build-support/rust/default-crate-overrides.nix#L24

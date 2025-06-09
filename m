From: "PeterWang-dev" <PeterWang-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLD linker does not have required nixpkgs wrapper script and flags
Date: Mon, 09 Jun 2025 13:01:32 +0000
Message-ID: <24744.c2955729859@nixpkgs.nixlore.dev>
In-Reply-To: <24744@nixpkgs.nixlore.dev>
References: <24744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24744#issuecomment-2955729859
X-GitHub-Login: PeterWang-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue causes `.so` not found of the executable built by rust-nightly using dynamic library. As rust-nightly changed the default linker from `ld` to `lld` . nix-community/fenix#191 rust-lang/rust#124129

From: "mati865" <mati865@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPackages.clippy fails to compile: can't find crate fmt_macros
Date: Fri, 10 Jan 2020 15:30:04 +0000
Message-ID: <77358.c573081499@nixpkgs.nixlore.dev>
In-Reply-To: <77358@nixpkgs.nixlore.dev>
References: <77358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77358#issuecomment-573081499
X-GitHub-Login: mati865
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does upstream build clippy?

By enabling [this option](https://github.com/rust-lang/rust/blob/2d8d559bbecf6272eb41f8a800e319238aa9d621/config.toml.example#L195).

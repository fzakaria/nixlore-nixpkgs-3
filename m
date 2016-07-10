From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] Rust: 1.9.0 -> 1.10.0
Date: Sun, 10 Jul 2016 20:50:02 +0000
Message-ID: <16807.c231610093@nixpkgs.nixlore.dev>
In-Reply-To: <16807@nixpkgs.nixlore.dev>
References: <16807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16807#issuecomment-231610093
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 you can find my code at https://github.com/the-kenny/nixpkgs/tree/rust-1.10.0

`nix-build $path-to-clone -A rustc` to reproduce the secret-key issue detailed in https://github.com/rust-lang/rust/issues/34722

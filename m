From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to install cargo subcommands with nix?
Date: Mon, 04 Jul 2016 02:49:08 +0000
Message-ID: <15003.c230194907@nixpkgs.nixlore.dev>
In-Reply-To: <15003@nixpkgs.nixlore.dev>
References: <15003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15003#issuecomment-230194907
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, if you ever wanted to install a cargo subcommand for the Nix-built Cargo, it would be sufficient to install the package containing the subcommand -- as long as a subcommand `cargo-foo` is found anywhere on your `$PATH`, running `cargo foo` will work ([source](https://github.com/rust-lang/cargo/wiki/Third-party-cargo-subcommands)).

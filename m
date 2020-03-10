From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: Search for matching Cargo.toml in sub directories
Date: Tue, 10 Mar 2020 12:26:44 +0000
Message-ID: <82155.c597058950@nixpkgs.nixlore.dev>
In-Reply-To: <82155@nixpkgs.nixlore.dev>
References: <82155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82155#issuecomment-597058950
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure of `cargo-download` (https://gist.githubusercontent.com/andir/47cefa42982b873e213ab4328419991c/raw/f7bca737264bbb4126f85e69fee25484620bd024/i9n0z4hcqkx9z7vf5pil4hlx83knymva-rust_url-1.6.0.drv.log) seems to be unrelated to this change. It fails due to a newer rustc version (is my first guess).

The tests also look fine and pass (on at least linux).

Thank you for adding this! :+1:

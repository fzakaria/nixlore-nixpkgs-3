From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cargo-udeps
Date: Mon, 11 Nov 2019 23:03:48 +0000
Message-ID: <70892.c552656968@nixpkgs.nixlore.dev>
In-Reply-To: <70892@nixpkgs.nixlore.dev>
References: <70892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70892#issuecomment-552656968
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I packaged the latest release of `cargo-udeps`.
Despite the mentioned issue still not being resolved, `cargo-udeps` compiles and runs fine with current stable rust (`rustc-1.38.0`).

To try the package you can use:
```shell
nix run -f https://github.com/B4dM4n/nixpkgs/archive/cargo-udeps.tar.gz cargo-udeps -c cargo-udeps
```

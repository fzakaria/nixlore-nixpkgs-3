From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-expand: 0.4.12 -> 0.4.13
Date: Mon, 12 Aug 2019 03:11:28 +0000
Message-ID: <66485.c520288374@nixpkgs.nixlore.dev>
In-Reply-To: <66485@nixpkgs.nixlore.dev>
References: <66485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66485#issuecomment-520288374
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cargo-expand` is a subcommand for `cargo`. You need to invoke `cargo-expand` via `cargo` command.
To test the binary files in `./result/bin`, consider the following commands:

```
[john@nixos:~/result/bin] PATH=.:$PATH cargo expand --version
cargo-expand 0.4.13
```
@jonringer

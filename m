From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: wrap bindgen to find header files in a nix-shell
Date: Tue, 28 Aug 2018 15:41:45 +0000
Message-ID: <45330.c416635765@nixpkgs.nixlore.dev>
In-Reply-To: <45330@nixpkgs.nixlore.dev>
References: <45330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45330#issuecomment-416635765
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by a small patch which I sent upstream: https://github.com/rust-lang-nursery/rust-bindgen/pull/1376
```
$ bindgen 
error: The following required arguments were not provided:
    <header>

USAGE:
    bindgen [FLAGS] [OPTIONS] <header> -- <clang-args>...

For more information try --help
```

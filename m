From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure size: protobuf depends on C++ compiler
Date: Sat, 10 Oct 2020 18:21:50 +0000
Message-ID: <73919.c706591047@nixpkgs.nixlore.dev>
In-Reply-To: <73919@nixpkgs.nixlore.dev>
References: <73919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73919#issuecomment-706591047
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not:

```
$ nix-store --query --references /nix/store/p4dcl742wd5hf0dkjqbzh4h8bjx7dx00-protobuf-3.13.0/
/nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31
/nix/store/9sfmwj09ij65qnc8dgv8h56gf12b60nn-zlib-1.2.11
/nix/store/vran8acwir59772hj4vscr7zribvp7l5-gcc-9.3.0-lib
/nix/store/p4dcl742wd5hf0dkjqbzh4h8bjx7dx00-protobuf-3.13.0
```

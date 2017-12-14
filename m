From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fails compiling clang/llvm
Date: Thu, 14 Dec 2017 14:20:59 +0000
Message-ID: <32656.c351723790@nixpkgs.nixlore.dev>
In-Reply-To: <32656@nixpkgs.nixlore.dev>
References: <32656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32656#issuecomment-351723790
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that's strange.

Unfortunately, I can't reproduce using either of the mentioned 18.03 hashes listed:
```
$ NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/8a7b2f889dd.tar.gz nix-build '<nixpkgs>' -A llvmPackages_5.llvm
/nix/store/3h97nnrgzsxa7khvjrvii8vk4xrkfjc5-llvm-5.0.0
$ NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/3eccd0b11d1.tar.gz nix-build '<nixpkgs>' -A llvmPackages_5.llvm
/nix/store/mbl8yykmd0ysmb1b3p6xqllpb4lxd7sn-llvm-5.0.0
```

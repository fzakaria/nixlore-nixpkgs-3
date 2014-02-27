From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lushtags: add package
Date: Thu, 27 Feb 2014 18:17:12 +0000
Message-ID: <1701.c36272941@nixpkgs.nixlore.dev>
In-Reply-To: <1701@nixpkgs.nixlore.dev>
References: <1701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1701#issuecomment-36272941
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to merge, but it won't even build:

```
building /nix/store/yrnclq2ypqjzyi601wpsapwvz045rmhc-lushtags-0.0.1
unpacking sources
unpacking source archive /nix/store/4fd0iwrpifc06aaqmnq5y5d5rhx3saaa-lushtags-0.0.1.tar.gz
source root is lushtags-0.0.1
patching sources
configuring
[1 of 1] Compiling Main             ( Setup.lhs, Setup.o )
Linking Setup ...
configure flags: --enable-split-objs --disable-library-profiling --disable-shared --enable-library-vanilla --disable-executable-dynamic --enable-tests 
Configuring lushtags-0.0.1...
Setup: At least the following dependencies are missing:
haskell-src-exts ==1.11.*, vector ==0.9.*
building
Setup: Run the 'configure' command first.
```

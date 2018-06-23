From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: disable default CA bundle
Date: Sat, 23 Jun 2018 10:36:14 +0000
Message-ID: <42415.c399663786@nixpkgs.nixlore.dev>
In-Reply-To: <42415@nixpkgs.nixlore.dev>
References: <42415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42415#issuecomment-399663786
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42415&attempt_id=cd551819-cdd8-4248-a327-8f87c2a89cb8)

Attempted: curl

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/543y4dg99m4wk6xs9n224ls57mkg2qi1-curl-7.60.0-man
checking for references to /build in /nix/store/543y4dg99m4wk6xs9n224ls57mkg2qi1-curl-7.60.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/ws3rbfq2qgi7m088qrgcazdgw7amnab1-curl-7.60.0-devdoc
gzipping man pages under /nix/store/ws3rbfq2qgi7m088qrgcazdgw7amnab1-curl-7.60.0-devdoc/share/man/
patching script interpreter paths in /nix/store/ws3rbfq2qgi7m088qrgcazdgw7amnab1-curl-7.60.0-devdoc
checking for references to /build in /nix/store/ws3rbfq2qgi7m088qrgcazdgw7amnab1-curl-7.60.0-devdoc...
shrinking RPATHs of ELF executables and libraries in /nix/store/iidk9yi0bf4msbfvsbxni5yf7w6yjshs-curl-7.60.0-debug
patching script interpreter paths in /nix/store/iidk9yi0bf4msbfvsbxni5yf7w6yjshs-curl-7.60.0-debug
checking for references to /build in /nix/store/iidk9yi0bf4msbfvsbxni5yf7w6yjshs-curl-7.60.0-debug...
/nix/store/vxygcc8idksrjhpbdhvvsrjrxyfnkl83-curl-7.60.0-bin
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.8 -> 8.0.0
Date: Tue, 16 Oct 2018 12:23:20 +0000
Message-ID: <48560.c430216510@nixpkgs.nixlore.dev>
In-Reply-To: <48560@nixpkgs.nixlore.dev>
References: <48560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48560#issuecomment-430216510
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48560&attempt_id=eccc4443-90fa-4e4d-a150-cf575f0c8a27)

Attempted: boehmgc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/al8wbfxlqh2abb7h4dzqlaf4ni2c55xi-boehm-gc-8.0.0-dev
patching script interpreter paths in /nix/store/al8wbfxlqh2abb7h4dzqlaf4ni2c55xi-boehm-gc-8.0.0-dev
checking for references to /build in /nix/store/al8wbfxlqh2abb7h4dzqlaf4ni2c55xi-boehm-gc-8.0.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/k30051m9q62fq5kzjqxswyjvqhzkdy7a-boehm-gc-8.0.0-doc
patching script interpreter paths in /nix/store/k30051m9q62fq5kzjqxswyjvqhzkdy7a-boehm-gc-8.0.0-doc
checking for references to /build in /nix/store/k30051m9q62fq5kzjqxswyjvqhzkdy7a-boehm-gc-8.0.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/dpqd4pyzng9shs7mmqj36bj0wx1hv4x9-boehm-gc-8.0.0-debug
patching script interpreter paths in /nix/store/dpqd4pyzng9shs7mmqj36bj0wx1hv4x9-boehm-gc-8.0.0-debug
checking for references to /build in /nix/store/dpqd4pyzng9shs7mmqj36bj0wx1hv4x9-boehm-gc-8.0.0-debug...
/nix/store/19wzql8r11ksq31a5n3qg182d6zvwjj7-boehm-gc-8.0.0
```

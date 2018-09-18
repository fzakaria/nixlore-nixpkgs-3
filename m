From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Validate meta.outputsToInstall
Date: Tue, 18 Sep 2018 16:43:34 +0000
Message-ID: <46838.c422465302@nixpkgs.nixlore.dev>
In-Reply-To: <46838@nixpkgs.nixlore.dev>
References: <46838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46838#issuecomment-422465302
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46838&attempt_id=75ef4b86-1e66-4933-99dd-5b7fbd1722b0)

Attempted: elf-header-real, stdenv

Partial log (click to expand)
```
these paths will be fetched (0.03 MiB download, 0.16 MiB unpacked):
  /nix/store/0psyvq9qnn2v0j2kv9zk6qkknpyf7wc0-elf-header
copying path '/nix/store/0psyvq9qnn2v0j2kv9zk6qkknpyf7wc0-elf-header' from 'https://cache.nixos.org'...
/nix/store/0psyvq9qnn2v0j2kv9zk6qkknpyf7wc0-elf-header
/nix/store/95bw3cdcgc8c0rrvqwvhvc805pdv7rmx-stdenv-darwin
```

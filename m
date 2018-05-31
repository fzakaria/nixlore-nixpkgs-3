From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-edit: 0.1.6 -> 0.3.0-beta.1
Date: Thu, 31 May 2018 07:50:59 +0000
Message-ID: <41301.c393442582@nixpkgs.nixlore.dev>
In-Reply-To: <41301@nixpkgs.nixlore.dev>
References: <41301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41301#issuecomment-393442582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41301&attempt_id=fcdbe587-b884-4e76-84de-72cb6ecd72fa)

Attempted: cargo-edit

Partial log (click to expand)
```
          clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)


error: aborting due to previous error

error: Could not compile `cargo-edit`.

To learn more, run the command again with --verbose.
builder for '/nix/store/vgz1250y68lbh06dmijffzwgqy7w8c9i-cargo-edit-0.3.0-beta.1.drv' failed with exit code 101
error: build of '/nix/store/vgz1250y68lbh06dmijffzwgqy7w8c9i-cargo-edit-0.3.0-beta.1.drv' failed
```

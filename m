From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mdbook: init at 0.1.3
Date: Wed, 21 Feb 2018 00:08:18 +0000
Message-ID: <35250.c367166305@nixpkgs.nixlore.dev>
In-Reply-To: <35250@nixpkgs.nixlore.dev>
References: <35250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35250#issuecomment-367166305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35250&attempt_id=fdb612ce-2fa3-4727-8b3a-59a11355a281)

Partial log (click to expand)
```
          clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)


error: aborting due to previous error

error: Could not compile `mdbook`.

To learn more, run the command again with --verbose.
builder for '/nix/store/syd9n315p00pzykxnvl9nf0pyl6l8pkr-mdbook-0.1.3.drv' failed with exit code 101
error: build of '/nix/store/syd9n315p00pzykxnvl9nf0pyl6l8pkr-mdbook-0.1.3.drv' failed
```

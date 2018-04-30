From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: init at 0.2.0
Date: Mon, 30 Apr 2018 20:34:24 +0000
Message-ID: <39748.c385520300@nixpkgs.nixlore.dev>
In-Reply-To: <39748@nixpkgs.nixlore.dev>
References: <39748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39748#issuecomment-385520300
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39748&attempt_id=2b5952c5-2151-4631-9faf-fee1360b8eba)

Attempted: bat

Partial log (click to expand)
```
          clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)


error: aborting due to previous error

error: Could not compile `bat`.

To learn more, run the command again with --verbose.
builder for '/nix/store/bq2p54ybkny990rfc0fv7y1r6i4x23vh-bat-0.2.0.drv' failed with exit code 101
error: build of '/nix/store/bq2p54ybkny990rfc0fv7y1r6i4x23vh-bat-0.2.0.drv' failed
```

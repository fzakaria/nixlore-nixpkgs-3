From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidlehook: 0.5.0 -> 0.6.0
Date: Thu, 08 Nov 2018 16:39:06 +0000
Message-ID: <49916.c437064833@nixpkgs.nixlore.dev>
In-Reply-To: <49916@nixpkgs.nixlore.dev>
References: <49916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49916#issuecomment-437064833
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49916&attempt_id=e01e6374-0bc6-4406-9cd5-58b52d603796)

Attempted: xidlehook

Partial log (click to expand)
```
          clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)


error: aborting due to previous error

error: Could not compile `failure_derive`.

To learn more, run the command again with --verbose.
builder for '/nix/store/i4jpnsk9ww2i5c18pw11sr5kj7q1gsnc-xidlehook-0.6.0.drv' failed with exit code 101
error: build of '/nix/store/i4jpnsk9ww2i5c18pw11sr5kj7q1gsnc-xidlehook-0.6.0.drv' failed
```

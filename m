From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel: 0.13.0 -> 0.15.0
Date: Fri, 13 Jul 2018 13:00:59 +0000
Message-ID: <42735.c404826617@nixpkgs.nixlore.dev>
In-Reply-To: <42735@nixpkgs.nixlore.dev>
References: <42735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42735#issuecomment-404826617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42735&attempt_id=d0015dab-c50b-4122-8e00-d3b00dd85b66)

Attempted: bazel_0_4

Partial log (click to expand)
```
	at com.sun.tools.javac.util.JavacMessages.lambda$add$0(JavacMessages.java:106)
	at com.sun.tools.javac.util.JavacMessages.getBundles(JavacMessages.java:125)
	... 15 more
[32mINFO: [0mBuilding complete.

[1A[KTarget //src:bazel failed to build
[32mINFO: [0mElapsed time: 474.710s, Critical Path: 311.48s

ERROR: Could not build Bazel
builder for ‘/nix/store/6im424r01pc1f4p6p735pks0416xd9rp-bazel-0.4.5.drv’ failed with exit code 1
error: build of ‘/nix/store/6im424r01pc1f4p6p735pks0416xd9rp-bazel-0.4.5.drv’ failed
```

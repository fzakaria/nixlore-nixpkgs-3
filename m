From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel 0.13
Date: Tue, 15 May 2018 09:46:21 +0000
Message-ID: <40525.c389108867@nixpkgs.nixlore.dev>
In-Reply-To: <40525@nixpkgs.nixlore.dev>
References: <40525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40525#issuecomment-389108867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40525&attempt_id=51ac9162-97da-4bf9-97f6-ccb64053c37f)

Attempted: bazel

Partial log (click to expand)
```
[2,076 / 2,210] no action
INFO: Elapsed time: 217.383s, Critical Path: 53.88s
[2,076 / 2,210] no action
INFO: 1706 processes: 1488 local, 218 worker.
[2,076 / 2,210] no action
FAILED: Build did NOT complete successfully

ERROR: Could not build Bazel
builder for '/nix/store/ahjv8qhsacyd6difl940v9bxdgyd7h6v-bazel-0.13.0.drv' failed with exit code 1
error: build of '/nix/store/ahjv8qhsacyd6difl940v9bxdgyd7h6v-bazel-0.13.0.drv' failed
```

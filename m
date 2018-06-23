From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: 2.1.0 -> 2.1.1
Date: Sat, 23 Jun 2018 16:06:59 +0000
Message-ID: <42437.c399689367@nixpkgs.nixlore.dev>
In-Reply-To: <42437@nixpkgs.nixlore.dev>
References: <42437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42437#issuecomment-399689367
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42437&attempt_id=62be3480-5b76-4ca0-8b97-8d81fb42f34a)

Attempted: urh

Partial log (click to expand)
```
shrinking /nix/store/nbs8qb7pzaxqgj0w2pn93x770vi8wfzs-urh-2.1.1/lib/python3.6/site-packages/urh/cythonext/signalFunctions.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/nbs8qb7pzaxqgj0w2pn93x770vi8wfzs-urh-2.1.1/lib/python3.6/site-packages/urh/dev/native/lib/hackrf.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/nbs8qb7pzaxqgj0w2pn93x770vi8wfzs-urh-2.1.1/lib/python3.6/site-packages/urh/dev/native/lib/rtlsdr.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nbs8qb7pzaxqgj0w2pn93x770vi8wfzs-urh-2.1.1/lib  /nix/store/nbs8qb7pzaxqgj0w2pn93x770vi8wfzs-urh-2.1.1/bin
patching script interpreter paths in /nix/store/nbs8qb7pzaxqgj0w2pn93x770vi8wfzs-urh-2.1.1
checking for references to /build in /nix/store/nbs8qb7pzaxqgj0w2pn93x770vi8wfzs-urh-2.1.1...
wrapping `/nix/store/nbs8qb7pzaxqgj0w2pn93x770vi8wfzs-urh-2.1.1/bin/urh_cli'...
wrapping `/nix/store/nbs8qb7pzaxqgj0w2pn93x770vi8wfzs-urh-2.1.1/bin/urh'...
postPatchMkspecs
```

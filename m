From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chessx: fix build
Date: Sat, 08 Sep 2018 10:20:31 +0000
Message-ID: <46359.c419629831@nixpkgs.nixlore.dev>
In-Reply-To: <46359@nixpkgs.nixlore.dev>
References: <46359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46359#issuecomment-419629831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46359&attempt_id=eba8685c-bad1-4b39-a21c-403d1431b8c0)

Attempted: chessx

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/v1q03kc7xaqci64ch674iaykw1hv9v5q-chessx-1.4.6
shrinking /nix/store/v1q03kc7xaqci64ch674iaykw1hv9v5q-chessx-1.4.6/bin/.chessx-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v1q03kc7xaqci64ch674iaykw1hv9v5q-chessx-1.4.6/bin
patching script interpreter paths in /nix/store/v1q03kc7xaqci64ch674iaykw1hv9v5q-chessx-1.4.6
checking for references to /build in /nix/store/v1q03kc7xaqci64ch674iaykw1hv9v5q-chessx-1.4.6...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/v1q03kc7xaqci64ch674iaykw1hv9v5q-chessx-1.4.6
```

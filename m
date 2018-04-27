From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubiks: fix build
Date: Fri, 27 Apr 2018 20:01:44 +0000
Message-ID: <39608.c385078986@nixpkgs.nixlore.dev>
In-Reply-To: <39608@nixpkgs.nixlore.dev>
References: <39608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39608#issuecomment-385078986
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39608&attempt_id=27f6725f-a034-4dc9-af10-f5fe06ecacd1)

Attempted: rubiks

Partial log (click to expand)
```
shrinking /nix/store/b1jqwv1hz7zyw93adxqzvk7nkq26cbmv-rubiks-20070912/bin/dikcube
shrinking /nix/store/b1jqwv1hz7zyw93adxqzvk7nkq26cbmv-rubiks-20070912/bin/cu2
shrinking /nix/store/b1jqwv1hz7zyw93adxqzvk7nkq26cbmv-rubiks-20070912/bin/mcube
shrinking /nix/store/b1jqwv1hz7zyw93adxqzvk7nkq26cbmv-rubiks-20070912/bin/cubex
shrinking /nix/store/b1jqwv1hz7zyw93adxqzvk7nkq26cbmv-rubiks-20070912/bin/optimal
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b1jqwv1hz7zyw93adxqzvk7nkq26cbmv-rubiks-20070912/bin
patching script interpreter paths in /nix/store/b1jqwv1hz7zyw93adxqzvk7nkq26cbmv-rubiks-20070912
checking for references to /build in /nix/store/b1jqwv1hz7zyw93adxqzvk7nkq26cbmv-rubiks-20070912...
/nix/store/b1jqwv1hz7zyw93adxqzvk7nkq26cbmv-rubiks-20070912
```

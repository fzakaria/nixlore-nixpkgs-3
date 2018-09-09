From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fiona: Fix darwin build
Date: Sun, 09 Sep 2018 19:41:09 +0000
Message-ID: <46435.c419739696@nixpkgs.nixlore.dev>
In-Reply-To: <46435@nixpkgs.nixlore.dev>
References: <46435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46435#issuecomment-419739696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46435&attempt_id=58be850f-ac29-48fb-a635-45f6f5367b59)

Attempted: python27Packages.fiona, python36Packages.fiona

Partial log (click to expand)
```
shrinking /nix/store/1m87mmlrwk3yk6qdwv1jx9p0fhc7fhr2-python3.6-Fiona-1.7.13/lib/python3.6/site-packages/fiona/_transform.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/1m87mmlrwk3yk6qdwv1jx9p0fhc7fhr2-python3.6-Fiona-1.7.13/lib/python3.6/site-packages/fiona/_err.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/1m87mmlrwk3yk6qdwv1jx9p0fhc7fhr2-python3.6-Fiona-1.7.13/lib/python3.6/site-packages/fiona/_geometry.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1m87mmlrwk3yk6qdwv1jx9p0fhc7fhr2-python3.6-Fiona-1.7.13/lib  /nix/store/1m87mmlrwk3yk6qdwv1jx9p0fhc7fhr2-python3.6-Fiona-1.7.13/bin
patching script interpreter paths in /nix/store/1m87mmlrwk3yk6qdwv1jx9p0fhc7fhr2-python3.6-Fiona-1.7.13
checking for references to /build in /nix/store/1m87mmlrwk3yk6qdwv1jx9p0fhc7fhr2-python3.6-Fiona-1.7.13...
wrapping `/nix/store/1m87mmlrwk3yk6qdwv1jx9p0fhc7fhr2-python3.6-Fiona-1.7.13/bin/fio'...
/nix/store/n3v1k5hkj313wz3s7s9gcvscyamn8vrw-python2.7-Fiona-1.7.13
/nix/store/1m87mmlrwk3yk6qdwv1jx9p0fhc7fhr2-python3.6-Fiona-1.7.13
```

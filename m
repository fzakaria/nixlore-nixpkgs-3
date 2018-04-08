From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.kmsxx: fix build
Date: Sun, 08 Apr 2018 21:25:05 +0000
Message-ID: <38147.c379583826@nixpkgs.nixlore.dev>
In-Reply-To: <38147@nixpkgs.nixlore.dev>
References: <38147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38147#issuecomment-379583826
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38147&attempt_id=d74dc90f-7d75-42a4-8555-6ae7aca269b9)

Attempted: python.pkgs.kmsxx, python3.pkgs.kmsxx

Partial log (click to expand)
```
shrinking /nix/store/gj9pa2gcvnccbvi14znhxsfvabb0dysi-python3.6-kmsxx-2017-10-10/bin/fbtest
shrinking /nix/store/gj9pa2gcvnccbvi14znhxsfvabb0dysi-python3.6-kmsxx-2017-10-10/bin/kmsprint
shrinking /nix/store/gj9pa2gcvnccbvi14znhxsfvabb0dysi-python3.6-kmsxx-2017-10-10/bin/kmstest
shrinking /nix/store/gj9pa2gcvnccbvi14znhxsfvabb0dysi-python3.6-kmsxx-2017-10-10/lib/python3.6/site-packages/pykms/pykms.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gj9pa2gcvnccbvi14znhxsfvabb0dysi-python3.6-kmsxx-2017-10-10/lib  /nix/store/gj9pa2gcvnccbvi14znhxsfvabb0dysi-python3.6-kmsxx-2017-10-10/bin
patching script interpreter paths in /nix/store/gj9pa2gcvnccbvi14znhxsfvabb0dysi-python3.6-kmsxx-2017-10-10
checking for references to /build in /nix/store/gj9pa2gcvnccbvi14znhxsfvabb0dysi-python3.6-kmsxx-2017-10-10...
/nix/store/cp21r7i9r05cyjdfxbqyh4c54l8s2xxd-python2.7-kmsxx-2017-10-10
/nix/store/gj9pa2gcvnccbvi14znhxsfvabb0dysi-python3.6-kmsxx-2017-10-10
```

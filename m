From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] errbot: 5.1.3 -> 5.2.0
Date: Sat, 26 May 2018 23:34:06 +0000
Message-ID: <41119.c392294602@nixpkgs.nixlore.dev>
In-Reply-To: <41119@nixpkgs.nixlore.dev>
References: <41119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41119#issuecomment-392294602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41119&attempt_id=44eafc6d-1022-4c1a-9267-491a08450e71)

Attempted: errbot

Partial log (click to expand)
```
Requirement already satisfied: pycparser in /nix/store/149y7g73gn2h30jcpy2h3irbd2ipki2s-python3.6-pycparser-2.18/lib/python3.6/site-packages (from cffi>=1.7; platform_python_implementation != "PyPy"->cryptography>=2.1.4->pyOpenSSL->errbot==5.2.0)
Installing collected packages: errbot
Successfully installed errbot-5.2.0
/private/tmp/nix-build-errbot-5.2.0.drv-0/errbot-5.2.0
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3sb2sb1yvjjzcanxv0xbm582bpsb4vcl-errbot-5.2.0/lib  /nix/store/3sb2sb1yvjjzcanxv0xbm582bpsb4vcl-errbot-5.2.0/bin
patching script interpreter paths in /nix/store/3sb2sb1yvjjzcanxv0xbm582bpsb4vcl-errbot-5.2.0
wrapping `/nix/store/3sb2sb1yvjjzcanxv0xbm582bpsb4vcl-errbot-5.2.0/bin/errbot'...
/nix/store/3sb2sb1yvjjzcanxv0xbm582bpsb4vcl-errbot-5.2.0
```

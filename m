From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmailieer: 0.6 -> 0.9
Date: Sun, 24 Jun 2018 08:43:32 +0000
Message-ID: <42506.c399739829@nixpkgs.nixlore.dev>
In-Reply-To: <42506@nixpkgs.nixlore.dev>
References: <42506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42506#issuecomment-399739829
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42506&attempt_id=36f23ff8-87b2-4b36-9932-64a27f46c0df)

Attempted: gmailieer

Partial log (click to expand)
```
Requirement already satisfied: pyasn1<0.5.0,>=0.4.1 in /nix/store/wjkhfb784z4xj0rjv7p65dgkb0af8ik4-python3.6-pyasn1-0.4.3/lib/python3.6/site-packages (from pyasn1-modules>=0.2.1->google-auth>=1.4.1->google-api-python-client==1.7.3) (0.4.3)
Installing collected packages: google-api-python-client
Successfully installed google-api-python-client-1.7.3
/private/tmp/nix-build-python3.6-google-api-python-client-1.7.3.drv-0/google-api-python-client-1.7.3
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4524cdpzjfai3yjw35l8jj39m75cf5kk-python3.6-google-api-python-client-1.7.3/lib
patching script interpreter paths in /nix/store/4524cdpzjfai3yjw35l8jj39m75cf5kk-python3.6-google-api-python-client-1.7.3
cannot build derivation '/nix/store/hkwfbcjm3l3wyx4w2m6hrarrqxjr547b-gmailieer-0.9.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/hkwfbcjm3l3wyx4w2m6hrarrqxjr547b-gmailieer-0.9.drv' failed
```

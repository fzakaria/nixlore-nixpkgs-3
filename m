From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: 2.4.2 -> 3.0.0
Date: Fri, 11 May 2018 11:37:49 +0000
Message-ID: <40340.c388339336@nixpkgs.nixlore.dev>
In-Reply-To: <40340@nixpkgs.nixlore.dev>
References: <40340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40340#issuecomment-388339336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40340&attempt_id=b929485f-2a9e-40fe-bc6c-36f5dcd31210)

Attempted: libwebsockets

Partial log (click to expand)
```
-- Installing: /nix/store/q0854f967sbbijv4dnrfl2bi79qmj7jg-libwebsockets-3.0.0/share/libwebsockets-test-server/generic-table/index.html
-- Installing: /nix/store/q0854f967sbbijv4dnrfl2bi79qmj7jg-libwebsockets-3.0.0/lib/cmake/libwebsockets/LibwebsocketsConfig.cmake
-- Installing: /nix/store/q0854f967sbbijv4dnrfl2bi79qmj7jg-libwebsockets-3.0.0/lib/cmake/libwebsockets/LibwebsocketsConfigVersion.cmake
-- Installing: /nix/store/q0854f967sbbijv4dnrfl2bi79qmj7jg-libwebsockets-3.0.0/lib/cmake/libwebsockets/LibwebsocketsTargets.cmake
-- Installing: /nix/store/q0854f967sbbijv4dnrfl2bi79qmj7jg-libwebsockets-3.0.0/lib/cmake/libwebsockets/LibwebsocketsTargets-release.cmake
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/q0854f967sbbijv4dnrfl2bi79qmj7jg-libwebsockets-3.0.0/lib  /nix/store/q0854f967sbbijv4dnrfl2bi79qmj7jg-libwebsockets-3.0.0/bin
patching script interpreter paths in /nix/store/q0854f967sbbijv4dnrfl2bi79qmj7jg-libwebsockets-3.0.0
/nix/store/q0854f967sbbijv4dnrfl2bi79qmj7jg-libwebsockets-3.0.0
```

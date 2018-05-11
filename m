From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: 2.4.2 -> 3.0.0
Date: Fri, 11 May 2018 11:38:33 +0000
Message-ID: <40340.c388339504@nixpkgs.nixlore.dev>
In-Reply-To: <40340@nixpkgs.nixlore.dev>
References: <40340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40340#issuecomment-388339504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40340&attempt_id=10018eb4-c708-40be-b2b5-e51a2877f72b)

Attempted: libwebsockets

Partial log (click to expand)
```
shrinking /nix/store/1ay641g5v5cv9f6wk11xc6hbpp01c4k9-libwebsockets-3.0.0/bin/libwebsockets-test-client
shrinking /nix/store/1ay641g5v5cv9f6wk11xc6hbpp01c4k9-libwebsockets-3.0.0/bin/libwebsockets-test-server-extpoll
shrinking /nix/store/1ay641g5v5cv9f6wk11xc6hbpp01c4k9-libwebsockets-3.0.0/bin/libwebsockets-test-fuzxy
shrinking /nix/store/1ay641g5v5cv9f6wk11xc6hbpp01c4k9-libwebsockets-3.0.0/bin/libwebsockets-test-server
shrinking /nix/store/1ay641g5v5cv9f6wk11xc6hbpp01c4k9-libwebsockets-3.0.0/lib/libwebsockets.so.13
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1ay641g5v5cv9f6wk11xc6hbpp01c4k9-libwebsockets-3.0.0/lib  /nix/store/1ay641g5v5cv9f6wk11xc6hbpp01c4k9-libwebsockets-3.0.0/bin
patching script interpreter paths in /nix/store/1ay641g5v5cv9f6wk11xc6hbpp01c4k9-libwebsockets-3.0.0
checking for references to /build in /nix/store/1ay641g5v5cv9f6wk11xc6hbpp01c4k9-libwebsockets-3.0.0...
/nix/store/1ay641g5v5cv9f6wk11xc6hbpp01c4k9-libwebsockets-3.0.0
```

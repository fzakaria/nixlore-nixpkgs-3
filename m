From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-mw: 4.4.3 -> 4.4.7
Date: Thu, 20 Sep 2018 23:43:17 +0000
Message-ID: <47076.c423368873@nixpkgs.nixlore.dev>
In-Reply-To: <47076@nixpkgs.nixlore.dev>
References: <47076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47076#issuecomment-423368873
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47076&attempt_id=5c16c3c4-9165-41b1-89c6-de6bb511da75)

Attempted: eid-mw

Partial log (click to expand)
```
shrinking /nix/store/vwc05zx7p13r5c1b51gyqr1wz6qp832d-eid-mw-4.4.7/bin/.eid-viewer-wrapped
shrinking /nix/store/vwc05zx7p13r5c1b51gyqr1wz6qp832d-eid-mw-4.4.7/lib/libbeidpkcs11.so.0.0.0
shrinking /nix/store/vwc05zx7p13r5c1b51gyqr1wz6qp832d-eid-mw-4.4.7/lib/libeidviewer.so.0.1.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vwc05zx7p13r5c1b51gyqr1wz6qp832d-eid-mw-4.4.7/lib  /nix/store/vwc05zx7p13r5c1b51gyqr1wz6qp832d-eid-mw-4.4.7/libexec  /nix/store/vwc05zx7p13r5c1b51gyqr1wz6qp832d-eid-mw-4.4.7/bin
patching script interpreter paths in /nix/store/vwc05zx7p13r5c1b51gyqr1wz6qp832d-eid-mw-4.4.7
/nix/store/vwc05zx7p13r5c1b51gyqr1wz6qp832d-eid-mw-4.4.7/bin/eid-nssdb: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/vwc05zx7p13r5c1b51gyqr1wz6qp832d-eid-mw-4.4.7/bin/beid-update-nssdb: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/vwc05zx7p13r5c1b51gyqr1wz6qp832d-eid-mw-4.4.7...
/nix/store/vwc05zx7p13r5c1b51gyqr1wz6qp832d-eid-mw-4.4.7
```

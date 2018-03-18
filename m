From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtkeychain: 0.7.0 -> 0.8.0
Date: Sun, 18 Mar 2018 19:34:03 +0000
Message-ID: <37333.c374037756@nixpkgs.nixlore.dev>
In-Reply-To: <37333@nixpkgs.nixlore.dev>
References: <37333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37333#issuecomment-374037756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37333&attempt_id=b63bfa62-90d5-4c4f-bd67-1b8f44330a8c)

Attempted: qtkeychain

Partial log (click to expand)
```
-- Installing: /nix/store/3zhrmiiyfrfk519d353c6iq6k8lqj957-qtkeychain-qt4-0.8.0/lib/cmake/QtKeychain/QtKeychainConfigVersion.cmake
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3zhrmiiyfrfk519d353c6iq6k8lqj957-qtkeychain-qt4-0.8.0
shrinking /nix/store/3zhrmiiyfrfk519d353c6iq6k8lqj957-qtkeychain-qt4-0.8.0/lib/libqtkeychain.so.0.8.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3zhrmiiyfrfk519d353c6iq6k8lqj957-qtkeychain-qt4-0.8.0/lib
patching script interpreter paths in /nix/store/3zhrmiiyfrfk519d353c6iq6k8lqj957-qtkeychain-qt4-0.8.0
checking for references to /tmp/nix-build-qtkeychain-qt4-0.8.0.drv-0 in /nix/store/3zhrmiiyfrfk519d353c6iq6k8lqj957-qtkeychain-qt4-0.8.0...
/nix/store/3zhrmiiyfrfk519d353c6iq6k8lqj957-qtkeychain-qt4-0.8.0
```

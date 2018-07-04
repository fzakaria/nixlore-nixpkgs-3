From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.libopenshot-audio: 0.1.5 -> 0.1.6
Date: Wed, 04 Jul 2018 05:26:46 +0000
Message-ID: <42985.c402367014@nixpkgs.nixlore.dev>
In-Reply-To: <42985@nixpkgs.nixlore.dev>
References: <42985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42985#issuecomment-402367014
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42985&attempt_id=7c765953-9bd6-4fe0-b3a5-dd26411aabe2)

Attempted: libsForQt5.libopenshot-audio

Partial log (click to expand)
```
-- Installing: /nix/store/ragxsrvbb4lda3fvp7cgq4zxpg8kv0ma-libopenshot-audio-0.1.6/bin/openshot-audio-test-sound
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ragxsrvbb4lda3fvp7cgq4zxpg8kv0ma-libopenshot-audio-0.1.6
shrinking /nix/store/ragxsrvbb4lda3fvp7cgq4zxpg8kv0ma-libopenshot-audio-0.1.6/bin/openshot-audio-test-sound
shrinking /nix/store/ragxsrvbb4lda3fvp7cgq4zxpg8kv0ma-libopenshot-audio-0.1.6/lib/libopenshot-audio.so.0.1.6
gzipping man pages under /nix/store/ragxsrvbb4lda3fvp7cgq4zxpg8kv0ma-libopenshot-audio-0.1.6/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ragxsrvbb4lda3fvp7cgq4zxpg8kv0ma-libopenshot-audio-0.1.6/lib  /nix/store/ragxsrvbb4lda3fvp7cgq4zxpg8kv0ma-libopenshot-audio-0.1.6/bin
patching script interpreter paths in /nix/store/ragxsrvbb4lda3fvp7cgq4zxpg8kv0ma-libopenshot-audio-0.1.6
checking for references to /build in /nix/store/ragxsrvbb4lda3fvp7cgq4zxpg8kv0ma-libopenshot-audio-0.1.6...
```

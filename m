From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sord: 0.16.0 -> 0.16.2
Date: Wed, 08 Aug 2018 09:07:28 +0000
Message-ID: <44690.c411339409@nixpkgs.nixlore.dev>
In-Reply-To: <44690@nixpkgs.nixlore.dev>
References: <44690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44690#issuecomment-411339409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44690&attempt_id=ad0c9466-783f-42a2-96b1-08363756ad7e)

Attempted: sord

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/hfsxpp1nhj2mp2lfqpp90cbibs90asb0-sord-0.16.2
shrinking /nix/store/hfsxpp1nhj2mp2lfqpp90cbibs90asb0-sord-0.16.2/bin/sord_validate
shrinking /nix/store/hfsxpp1nhj2mp2lfqpp90cbibs90asb0-sord-0.16.2/bin/sordi
shrinking /nix/store/hfsxpp1nhj2mp2lfqpp90cbibs90asb0-sord-0.16.2/lib/libsord-0.so.0.16.2
gzipping man pages under /nix/store/hfsxpp1nhj2mp2lfqpp90cbibs90asb0-sord-0.16.2/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hfsxpp1nhj2mp2lfqpp90cbibs90asb0-sord-0.16.2/lib  /nix/store/hfsxpp1nhj2mp2lfqpp90cbibs90asb0-sord-0.16.2/bin 
patching script interpreter paths in /nix/store/hfsxpp1nhj2mp2lfqpp90cbibs90asb0-sord-0.16.2
checking for references to /tmp/nix-build-sord-0.16.2.drv-0 in /nix/store/hfsxpp1nhj2mp2lfqpp90cbibs90asb0-sord-0.16.2...
/nix/store/hfsxpp1nhj2mp2lfqpp90cbibs90asb0-sord-0.16.2
```

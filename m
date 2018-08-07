From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Hangups 0.4.5
Date: Tue, 07 Aug 2018 22:13:46 +0000
Message-ID: <44425.c411220303@nixpkgs.nixlore.dev>
In-Reply-To: <44425@nixpkgs.nixlore.dev>
References: <44425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44425#issuecomment-411220303
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44425&attempt_id=989d0f74-e47d-43e7-aec6-cb24f9a46430)

Attempted: python2.pkgs.readlike, hangups

Partial log (click to expand)
```
/build/hangups-0.4.5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/68vddj0s4j7ll6d21kjsz8fp22ijqr1a-hangups-0.4.5
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/68vddj0s4j7ll6d21kjsz8fp22ijqr1a-hangups-0.4.5/lib  /nix/store/68vddj0s4j7ll6d21kjsz8fp22ijqr1a-hangups-0.4.5/bin
patching script interpreter paths in /nix/store/68vddj0s4j7ll6d21kjsz8fp22ijqr1a-hangups-0.4.5
checking for references to /build in /nix/store/68vddj0s4j7ll6d21kjsz8fp22ijqr1a-hangups-0.4.5...
wrapping `/nix/store/68vddj0s4j7ll6d21kjsz8fp22ijqr1a-hangups-0.4.5/bin/hangups'...
/nix/store/ffm3k068bcl77q6hwm9n7li89kppy6cj-python2.7-readlike-0.1.2
/nix/store/68vddj0s4j7ll6d21kjsz8fp22ijqr1a-hangups-0.4.5
```

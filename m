From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: 4.1.2 -> 4.1.3
Date: Wed, 19 Sep 2018 21:50:03 +0000
Message-ID: <46917.c422970527@nixpkgs.nixlore.dev>
In-Reply-To: <46917@nixpkgs.nixlore.dev>
References: <46917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46917#issuecomment-422970527
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46917&attempt_id=ef9abddf-05a1-4dd7-8d6a-3e1076ac7a61)

Attempted: qbittorrent

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xndnraks2n8rslfpxrpadbaizhdfpn6b-qbittorrent-4.1.3
shrinking /nix/store/xndnraks2n8rslfpxrpadbaizhdfpn6b-qbittorrent-4.1.3/bin/qbittorrent
gzipping man pages under /nix/store/xndnraks2n8rslfpxrpadbaizhdfpn6b-qbittorrent-4.1.3/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xndnraks2n8rslfpxrpadbaizhdfpn6b-qbittorrent-4.1.3/bin
patching script interpreter paths in /nix/store/xndnraks2n8rslfpxrpadbaizhdfpn6b-qbittorrent-4.1.3
checking for references to /build in /nix/store/xndnraks2n8rslfpxrpadbaizhdfpn6b-qbittorrent-4.1.3...
postPatchMkspecs
/nix/store/xndnraks2n8rslfpxrpadbaizhdfpn6b-qbittorrent-4.1.3
```

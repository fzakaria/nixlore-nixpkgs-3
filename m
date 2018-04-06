From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark-gtk: 2.4.5 -> 2.4.6
Date: Fri, 06 Apr 2018 16:44:14 +0000
Message-ID: <38498.c379310167@nixpkgs.nixlore.dev>
In-Reply-To: <38498@nixpkgs.nixlore.dev>
References: <38498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38498#issuecomment-379310167
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38498&attempt_id=f2184c4b-b2c3-463e-90d0-daa6a155dde8)

Attempted: wireshark-qt, wireshark-cli

Partial log (click to expand)
```
shrinking /nix/store/ibs4hd8cmsrm3lan212v62js17wmk808-wireshark-qt-2.4.6/lib/libwiretap.so.7.0.6
shrinking /nix/store/ibs4hd8cmsrm3lan212v62js17wmk808-wireshark-qt-2.4.6/lib/libwscodecs.so.1.1.0
gzipping man pages under /nix/store/ibs4hd8cmsrm3lan212v62js17wmk808-wireshark-qt-2.4.6/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ibs4hd8cmsrm3lan212v62js17wmk808-wireshark-qt-2.4.6/lib  /nix/store/ibs4hd8cmsrm3lan212v62js17wmk808-wireshark-qt-2.4.6/bin
patching script interpreter paths in /nix/store/ibs4hd8cmsrm3lan212v62js17wmk808-wireshark-qt-2.4.6
checking for references to /tmp/nix-build-wireshark-qt-2.4.6.drv-0 in /nix/store/ibs4hd8cmsrm3lan212v62js17wmk808-wireshark-qt-2.4.6...
postPatchMkspecs
/nix/store/ibs4hd8cmsrm3lan212v62js17wmk808-wireshark-qt-2.4.6
/nix/store/jvwgswnpx1m2ra8hl5xdhi4yrji0jzhs-wireshark-cli-2.4.6
```

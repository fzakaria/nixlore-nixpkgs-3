From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark-gtk: 2.4.5 -> 2.4.6
Date: Fri, 06 Apr 2018 16:44:27 +0000
Message-ID: <38498.c379310228@nixpkgs.nixlore.dev>
In-Reply-To: <38498@nixpkgs.nixlore.dev>
References: <38498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38498#issuecomment-379310228
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38498&attempt_id=fd94fef0-b383-4582-b081-6d32c6c1f498)

Attempted: wireshark-qt, wireshark-cli

Partial log (click to expand)
```
shrinking /nix/store/ibs4hd8cmsrm3lan212v62js17wmk808-wireshark-qt-2.4.6/lib/libwscodecs.so.1.1.0
shrinking /nix/store/ibs4hd8cmsrm3lan212v62js17wmk808-wireshark-qt-2.4.6/lib/libwireshark.so.10.1.6
shrinking /nix/store/ibs4hd8cmsrm3lan212v62js17wmk808-wireshark-qt-2.4.6/lib/libwiretap.so.7.0.6
shrinking /nix/store/ibs4hd8cmsrm3lan212v62js17wmk808-wireshark-qt-2.4.6/lib/libwsutil.so.8.0.0
gzipping man pages under /nix/store/ibs4hd8cmsrm3lan212v62js17wmk808-wireshark-qt-2.4.6/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ibs4hd8cmsrm3lan212v62js17wmk808-wireshark-qt-2.4.6/lib  /nix/store/ibs4hd8cmsrm3lan212v62js17wmk808-wireshark-qt-2.4.6/bin
patching script interpreter paths in /nix/store/ibs4hd8cmsrm3lan212v62js17wmk808-wireshark-qt-2.4.6
checking for references to /build in /nix/store/ibs4hd8cmsrm3lan212v62js17wmk808-wireshark-qt-2.4.6...
postPatchMkspecs
```

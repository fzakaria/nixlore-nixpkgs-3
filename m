From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfdump: 1.6.15 -> 1.6.16
Date: Wed, 28 Feb 2018 07:45:06 +0000
Message-ID: <35920.c369149340@nixpkgs.nixlore.dev>
In-Reply-To: <35920@nixpkgs.nixlore.dev>
References: <35920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35920#issuecomment-369149340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35920&attempt_id=d8b5d576-49f4-442f-aa2f-85afc810762f)

Partial log (click to expand)
```
shrinking /nix/store/k2lpmpagk4z891d795ll5n6hvn0azwwh-nfdump-1.6.16/bin/nfreplay
shrinking /nix/store/k2lpmpagk4z891d795ll5n6hvn0azwwh-nfdump-1.6.16/bin/nfdump
shrinking /nix/store/k2lpmpagk4z891d795ll5n6hvn0azwwh-nfdump-1.6.16/bin/nfcapd
shrinking /nix/store/k2lpmpagk4z891d795ll5n6hvn0azwwh-nfdump-1.6.16/lib/libnfdump-1.6.15.so
gzipping man pages under /nix/store/k2lpmpagk4z891d795ll5n6hvn0azwwh-nfdump-1.6.16/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k2lpmpagk4z891d795ll5n6hvn0azwwh-nfdump-1.6.16/lib  /nix/store/k2lpmpagk4z891d795ll5n6hvn0azwwh-nfdump-1.6.16/bin
patching script interpreter paths in /nix/store/k2lpmpagk4z891d795ll5n6hvn0azwwh-nfdump-1.6.16
checking for references to /build in /nix/store/k2lpmpagk4z891d795ll5n6hvn0azwwh-nfdump-1.6.16...
/nix/store/k2lpmpagk4z891d795ll5n6hvn0azwwh-nfdump-1.6.16
```

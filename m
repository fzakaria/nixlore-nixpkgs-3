From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [RDY] fcitx: fix keyboard not found
Date: Tue, 19 Sep 2017 11:57:33 +0000
Message-ID: <29558.c330516467@nixpkgs.nixlore.dev>
In-Reply-To: <29558@nixpkgs.nixlore.dev>
References: <29558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29558#issuecomment-330516467
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The message changed to sthg else after a nixos-rebuild:
```
[ 65%] Linking C executable comp-spell-dict
[ 65%] Built target comp-spell-dict
Scanning dependencies of target spell-en-download
CMake Error in /dev/stdin:
  Error while reading Byte-Order-Mark.  File not seekable?
```

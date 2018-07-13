From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 24.0.0 -> 25.0.0
Date: Fri, 13 Jul 2018 08:32:28 +0000
Message-ID: <43463.c404765660@nixpkgs.nixlore.dev>
In-Reply-To: <43463@nixpkgs.nixlore.dev>
References: <43463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43463#issuecomment-404765660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43463&attempt_id=2153bf0b-04bc-4a85-aeb2-00a537fd8438)

Attempted: mkvtoolnix

Partial log (click to expand)
```
         CXX src/extract/xtr_avc.cpp
         CXX src/extract/xtr_ivf.cpp
         CXX src/extract/chapters.cpp
          AR src/extract/libmtxextract.a
      RANLIB src/extract/libmtxextract.a
        LINK src/mkvextract
         CXX src/propedit/propedit.cpp
         CXX src/propedit/segment_info_target.cpp
building of '/nix/store/lpihjfk7s1dymccp4n09gbdg3i3cc1za-mkvtoolnix-25.0.0.drv' timed out after 3600 seconds
error: build of '/nix/store/lpihjfk7s1dymccp4n09gbdg3i3cc1za-mkvtoolnix-25.0.0.drv' failed
```

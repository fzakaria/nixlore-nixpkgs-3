From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Cross-platform "unixtools"
Date: Mon, 26 Mar 2018 04:37:38 +0000
Message-ID: <37840.c376044136@nixpkgs.nixlore.dev>
In-Reply-To: <37840@nixpkgs.nixlore.dev>
References: <37840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37840#issuecomment-376044136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37840&attempt_id=ccd22772-cbf2-42c7-985c-be8482dabc1d)

Attempted: nettools, unixtools

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/ahv09dni626hsm699f56ga0hsr909d6f-unixtools.drv
these paths will be fetched (0.11 MiB download, 0.45 MiB unpacked):
  /nix/store/vwbcdkz7xjyy03z5lnryldyrdwrk0pwk-net-tools-1.60_p20170221182432
copying path '/nix/store/vwbcdkz7xjyy03z5lnryldyrdwrk0pwk-net-tools-1.60_p20170221182432' from 'https://cache.nixos.org'...
building '/nix/store/ahv09dni626hsm699f56ga0hsr909d6f-unixtools.drv'...
created 124 symlinks in user environment
/nix/store/vwbcdkz7xjyy03z5lnryldyrdwrk0pwk-net-tools-1.60_p20170221182432
/nix/store/xqwffvnn0ysg921r90qskpxy8wmzsjgx-unixtools
```

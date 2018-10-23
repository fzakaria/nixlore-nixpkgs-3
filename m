From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: 2.3.0 -> 2.4.0
Date: Tue, 23 Oct 2018 09:37:58 +0000
Message-ID: <48865.c432174322@nixpkgs.nixlore.dev>
In-Reply-To: <48865@nixpkgs.nixlore.dev>
References: <48865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48865#issuecomment-432174322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48865&attempt_id=ffd57dad-7a09-4ec8-9ca4-6f654901311e)

Attempted: urh

Partial log (click to expand)
```
shrinking /nix/store/wbk5hnfz0cxfng9ly43zdkcf60j21hhn-urh-2.4.0/lib/python3.6/site-packages/urh/dev/native/lib/hackrf.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/wbk5hnfz0cxfng9ly43zdkcf60j21hhn-urh-2.4.0/lib/python3.6/site-packages/urh/dev/native/lib/rtlsdr.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wbk5hnfz0cxfng9ly43zdkcf60j21hhn-urh-2.4.0/lib  /nix/store/wbk5hnfz0cxfng9ly43zdkcf60j21hhn-urh-2.4.0/bin
patching script interpreter paths in /nix/store/wbk5hnfz0cxfng9ly43zdkcf60j21hhn-urh-2.4.0
checking for references to /build in /nix/store/wbk5hnfz0cxfng9ly43zdkcf60j21hhn-urh-2.4.0...
wrapping `/nix/store/wbk5hnfz0cxfng9ly43zdkcf60j21hhn-urh-2.4.0/bin/urh_cli'...
wrapping `/nix/store/wbk5hnfz0cxfng9ly43zdkcf60j21hhn-urh-2.4.0/bin/urh'...
postPatchMkspecs
/nix/store/wbk5hnfz0cxfng9ly43zdkcf60j21hhn-urh-2.4.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stupidterm: 2018-03-10 -> 2018-09-25
Date: Thu, 27 Sep 2018 16:20:04 +0000
Message-ID: <47428.c425154926@nixpkgs.nixlore.dev>
In-Reply-To: <47428@nixpkgs.nixlore.dev>
References: <47428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47428#issuecomment-425154926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47428&attempt_id=02132c4d-53f3-494c-abb7-3dd5df9a89f6)

Attempted: stupidterm

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0rmjv87sh3qzqzcld6ssnmr8skba7x24-stupidterm-2018-09-25
shrinking /nix/store/0rmjv87sh3qzqzcld6ssnmr8skba7x24-stupidterm-2018-09-25/bin/stupidterm
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0rmjv87sh3qzqzcld6ssnmr8skba7x24-stupidterm-2018-09-25/bin
patching script interpreter paths in /nix/store/0rmjv87sh3qzqzcld6ssnmr8skba7x24-stupidterm-2018-09-25
checking for references to /build in /nix/store/0rmjv87sh3qzqzcld6ssnmr8skba7x24-stupidterm-2018-09-25...
/nix/store/0rmjv87sh3qzqzcld6ssnmr8skba7x24-stupidterm-2018-09-25
```

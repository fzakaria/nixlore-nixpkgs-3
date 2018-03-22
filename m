From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmsxx: build with gcc6
Date: Thu, 22 Mar 2018 20:52:24 +0000
Message-ID: <37653.c375453623@nixpkgs.nixlore.dev>
In-Reply-To: <37653@nixpkgs.nixlore.dev>
References: <37653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37653#issuecomment-375453623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37653&attempt_id=12eebd65-dd3a-4d9c-b99c-0498e8b14427)

Attempted: kmsxx

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6bzw06vcfl8pf259kl2z2187skrhz571-kmsxx-2017-10-10
shrinking /nix/store/6bzw06vcfl8pf259kl2z2187skrhz571-kmsxx-2017-10-10/bin/fbtest
shrinking /nix/store/6bzw06vcfl8pf259kl2z2187skrhz571-kmsxx-2017-10-10/bin/kmsprint
shrinking /nix/store/6bzw06vcfl8pf259kl2z2187skrhz571-kmsxx-2017-10-10/bin/kmstest
shrinking /nix/store/6bzw06vcfl8pf259kl2z2187skrhz571-kmsxx-2017-10-10/lib/python2.7/site-packages/pykms/pykms.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6bzw06vcfl8pf259kl2z2187skrhz571-kmsxx-2017-10-10/lib  /nix/store/6bzw06vcfl8pf259kl2z2187skrhz571-kmsxx-2017-10-10/bin
patching script interpreter paths in /nix/store/6bzw06vcfl8pf259kl2z2187skrhz571-kmsxx-2017-10-10
checking for references to /build in /nix/store/6bzw06vcfl8pf259kl2z2187skrhz571-kmsxx-2017-10-10...
/nix/store/6bzw06vcfl8pf259kl2z2187skrhz571-kmsxx-2017-10-10
```

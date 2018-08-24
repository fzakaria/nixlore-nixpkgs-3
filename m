From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: 2.14.9 -> 2.14.16
Date: Fri, 24 Aug 2018 17:37:01 +0000
Message-ID: <45594.c415829492@nixpkgs.nixlore.dev>
In-Reply-To: <45594@nixpkgs.nixlore.dev>
References: <45594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45594#issuecomment-415829492
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45594&attempt_id=e8760dc7-d36d-4675-8a0c-af46e574bb6f)

Attempted: flexget

Partial log (click to expand)
```
/build/FlexGet-2.14.16
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fbip83ccavg2fs0z1g9vsrjn8iigg9gn-FlexGet-2.14.16
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fbip83ccavg2fs0z1g9vsrjn8iigg9gn-FlexGet-2.14.16/lib  /nix/store/fbip83ccavg2fs0z1g9vsrjn8iigg9gn-FlexGet-2.14.16/bin
patching script interpreter paths in /nix/store/fbip83ccavg2fs0z1g9vsrjn8iigg9gn-FlexGet-2.14.16
checking for references to /build in /nix/store/fbip83ccavg2fs0z1g9vsrjn8iigg9gn-FlexGet-2.14.16...
wrapping `/nix/store/fbip83ccavg2fs0z1g9vsrjn8iigg9gn-FlexGet-2.14.16/bin/flexget'...
wrapping `/nix/store/fbip83ccavg2fs0z1g9vsrjn8iigg9gn-FlexGet-2.14.16/bin/flexget-headless'...
```

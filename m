From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensubdiv: 3.3.1 -> 3.3.2
Date: Wed, 18 Jul 2018 16:35:46 +0000
Message-ID: <43746.c405995647@nixpkgs.nixlore.dev>
In-Reply-To: <43746@nixpkgs.nixlore.dev>
References: <43746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43746#issuecomment-405995647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43746&attempt_id=bcc14f32-7a5c-4e4a-8be1-1fa847985f8e)

Attempted: opensubdiv

Partial log (click to expand)
```
shrinking /nix/store/n1dw1q7h4659qvqfshpbird0i8fg6j4g-opensubdiv-3.3.2/lib/libosdCPU.so.3.3.2
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n1dw1q7h4659qvqfshpbird0i8fg6j4g-opensubdiv-3.3.2/lib  /nix/store/n1dw1q7h4659qvqfshpbird0i8fg6j4g-opensubdiv-3.3.2/bin
patching script interpreter paths in /nix/store/n1dw1q7h4659qvqfshpbird0i8fg6j4g-opensubdiv-3.3.2
checking for references to /build in /nix/store/n1dw1q7h4659qvqfshpbird0i8fg6j4g-opensubdiv-3.3.2...
/nix/store/n1dw1q7h4659qvqfshpbird0i8fg6j4g-opensubdiv-3.3.2
shrinking RPATHs of ELF executables and libraries in /nix/store/47m3gjp13c7v9rr0ivpgjlbygdm539w8-opensubdiv-3.3.2-dev
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/47m3gjp13c7v9rr0ivpgjlbygdm539w8-opensubdiv-3.3.2-dev
checking for references to /build in /nix/store/47m3gjp13c7v9rr0ivpgjlbygdm539w8-opensubdiv-3.3.2-dev...
```

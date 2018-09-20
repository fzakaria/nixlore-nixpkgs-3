From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inboxer: 1.1.4 -> 1.1.5
Date: Thu, 20 Sep 2018 20:05:52 +0000
Message-ID: <47047.c423315232@nixpkgs.nixlore.dev>
In-Reply-To: <47047@nixpkgs.nixlore.dev>
References: <47047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47047#issuecomment-423315232
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47047&attempt_id=7ae4b5bb-6b2d-4319-9571-1b85fc307559)

Attempted: inboxer

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8kdqvwrhm1kpmpk7lb3ayihpcca9inm8-inboxer-1.1.5/bin
patching script interpreter paths in /nix/store/8kdqvwrhm1kpmpk7lb3ayihpcca9inm8-inboxer-1.1.5
head: error writing 'standard output': Broken pipe
checking for references to /build in /nix/store/8kdqvwrhm1kpmpk7lb3ayihpcca9inm8-inboxer-1.1.5...
shrinking RPATHs of ELF executables and libraries in /nix/store/8kdqvwrhm1kpmpk7lb3ayihpcca9inm8-inboxer-1.1.5
shrinking /nix/store/8kdqvwrhm1kpmpk7lb3ayihpcca9inm8-inboxer-1.1.5/opt/Inboxer/libffmpeg.so
shrinking /nix/store/8kdqvwrhm1kpmpk7lb3ayihpcca9inm8-inboxer-1.1.5/opt/Inboxer/libnode.so
shrinking /nix/store/8kdqvwrhm1kpmpk7lb3ayihpcca9inm8-inboxer-1.1.5/opt/Inboxer/.inboxer-wrapped
/nix/store/8kdqvwrhm1kpmpk7lb3ayihpcca9inm8-inboxer-1.1.5
```

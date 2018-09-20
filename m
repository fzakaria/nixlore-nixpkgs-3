From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-client: 6.2.4 -> 6.2.5
Date: Thu, 20 Sep 2018 10:25:18 +0000
Message-ID: <46950.c423130561@nixpkgs.nixlore.dev>
In-Reply-To: <46950@nixpkgs.nixlore.dev>
References: <46950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46950#issuecomment-423130561
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46950&attempt_id=f063b7f7-dec2-4117-898e-b258b9186e5c)

Attempted: seafile-client

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qshwjvi8fmzjhrnmyic45xlbkgzmy0n2-seafile-client-6.2.5
shrinking /nix/store/qshwjvi8fmzjhrnmyic45xlbkgzmy0n2-seafile-client-6.2.5/bin/.seafile-applet-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qshwjvi8fmzjhrnmyic45xlbkgzmy0n2-seafile-client-6.2.5/bin
patching script interpreter paths in /nix/store/qshwjvi8fmzjhrnmyic45xlbkgzmy0n2-seafile-client-6.2.5
checking for references to /build in /nix/store/qshwjvi8fmzjhrnmyic45xlbkgzmy0n2-seafile-client-6.2.5...
postPatchMkspecs
postPatchMkspecs
/nix/store/qshwjvi8fmzjhrnmyic45xlbkgzmy0n2-seafile-client-6.2.5
```

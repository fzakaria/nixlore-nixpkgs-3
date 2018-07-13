From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsdist: 1.3.0 -> 1.3.2
Date: Fri, 13 Jul 2018 12:32:50 +0000
Message-ID: <43477.c404820006@nixpkgs.nixlore.dev>
In-Reply-To: <43477@nixpkgs.nixlore.dev>
References: <43477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43477#issuecomment-404820006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43477&attempt_id=acb5331e-9b27-4625-bc0f-8222e6fc0935)

Attempted: dnsdist

Partial log (click to expand)
```
make[1]: Leaving directory '/build/dnsdist-1.3.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1qcfln0i077yxpnpw33i9rvqm4x1akjx-dnsdist-1.3.2
shrinking /nix/store/1qcfln0i077yxpnpw33i9rvqm4x1akjx-dnsdist-1.3.2/bin/dnsdist
gzipping man pages under /nix/store/1qcfln0i077yxpnpw33i9rvqm4x1akjx-dnsdist-1.3.2/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1qcfln0i077yxpnpw33i9rvqm4x1akjx-dnsdist-1.3.2/lib  /nix/store/1qcfln0i077yxpnpw33i9rvqm4x1akjx-dnsdist-1.3.2/bin
patching script interpreter paths in /nix/store/1qcfln0i077yxpnpw33i9rvqm4x1akjx-dnsdist-1.3.2
checking for references to /build in /nix/store/1qcfln0i077yxpnpw33i9rvqm4x1akjx-dnsdist-1.3.2...
/nix/store/1qcfln0i077yxpnpw33i9rvqm4x1akjx-dnsdist-1.3.2
```

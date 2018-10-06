From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: 9.24 -> 9.25
Date: Sat, 06 Oct 2018 00:23:35 +0000
Message-ID: <47948.c427530937@nixpkgs.nixlore.dev>
In-Reply-To: <47948@nixpkgs.nixlore.dev>
References: <47948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47948#issuecomment-427530937
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47948&attempt_id=3e4cb21c-ece9-4091-9881-e340cc430e1e)

Attempted: ghostscript

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/jw17fv6rx0qzkvdimvijh73cn2dxb704-ghostscript-9.25-man
gzipping man pages under /nix/store/jw17fv6rx0qzkvdimvijh73cn2dxb704-ghostscript-9.25-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/jw17fv6rx0qzkvdimvijh73cn2dxb704-ghostscript-9.25-man
checking for references to /build in /nix/store/jw17fv6rx0qzkvdimvijh73cn2dxb704-ghostscript-9.25-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/hqqyj6q2kj57c044qd64y8wb59hgjd2a-ghostscript-9.25-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hqqyj6q2kj57c044qd64y8wb59hgjd2a-ghostscript-9.25-doc
checking for references to /build in /nix/store/hqqyj6q2kj57c044qd64y8wb59hgjd2a-ghostscript-9.25-doc...
/nix/store/113hnj9nlbir8lhx1s4fw81073mlfyqh-ghostscript-9.25
```

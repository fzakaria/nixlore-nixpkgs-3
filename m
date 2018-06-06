From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quodlibet: 4.0.2 -> 4.1.0
Date: Wed, 06 Jun 2018 04:57:58 +0000
Message-ID: <41523.c394940241@nixpkgs.nixlore.dev>
In-Reply-To: <41523@nixpkgs.nixlore.dev>
References: <41523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41523#issuecomment-394940241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41523&attempt_id=bc0fb36d-a8c7-4eaa-b0b0-8def86a37a73)

Attempted: quodlibet

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/m24dq5wcdf0rrvwb2h5z16vz3hy2ng93-quodlibet-4.1.0
gzipping man pages under /nix/store/m24dq5wcdf0rrvwb2h5z16vz3hy2ng93-quodlibet-4.1.0/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m24dq5wcdf0rrvwb2h5z16vz3hy2ng93-quodlibet-4.1.0/lib  /nix/store/m24dq5wcdf0rrvwb2h5z16vz3hy2ng93-quodlibet-4.1.0/bin
patching script interpreter paths in /nix/store/m24dq5wcdf0rrvwb2h5z16vz3hy2ng93-quodlibet-4.1.0
checking for references to /build in /nix/store/m24dq5wcdf0rrvwb2h5z16vz3hy2ng93-quodlibet-4.1.0...
wrapping `/nix/store/m24dq5wcdf0rrvwb2h5z16vz3hy2ng93-quodlibet-4.1.0/bin/.quodlibet-wrapped'...
wrapping `/nix/store/m24dq5wcdf0rrvwb2h5z16vz3hy2ng93-quodlibet-4.1.0/bin/.operon-wrapped'...
wrapping `/nix/store/m24dq5wcdf0rrvwb2h5z16vz3hy2ng93-quodlibet-4.1.0/bin/.exfalso-wrapped'...
/nix/store/m24dq5wcdf0rrvwb2h5z16vz3hy2ng93-quodlibet-4.1.0
```

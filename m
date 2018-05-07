From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libu2f-server: 1.0.1 -> 1.1.0
Date: Mon, 07 May 2018 20:10:54 +0000
Message-ID: <40138.c387188850@nixpkgs.nixlore.dev>
In-Reply-To: <40138@nixpkgs.nixlore.dev>
References: <40138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40138#issuecomment-387188850
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40138&attempt_id=c2873803-b446-483b-af1e-9c1785346997)

Attempted: libu2f-server, pam_u2f

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/060b4y11qfvx26lxnzll5yj8ifcvkkwz-pam_u2f-1.0.6
shrinking /nix/store/060b4y11qfvx26lxnzll5yj8ifcvkkwz-pam_u2f-1.0.6/bin/pamu2fcfg
shrinking /nix/store/060b4y11qfvx26lxnzll5yj8ifcvkkwz-pam_u2f-1.0.6/lib/security/pam_u2f.so
gzipping man pages under /nix/store/060b4y11qfvx26lxnzll5yj8ifcvkkwz-pam_u2f-1.0.6/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/060b4y11qfvx26lxnzll5yj8ifcvkkwz-pam_u2f-1.0.6/lib  /nix/store/060b4y11qfvx26lxnzll5yj8ifcvkkwz-pam_u2f-1.0.6/bin
patching script interpreter paths in /nix/store/060b4y11qfvx26lxnzll5yj8ifcvkkwz-pam_u2f-1.0.6
checking for references to /build in /nix/store/060b4y11qfvx26lxnzll5yj8ifcvkkwz-pam_u2f-1.0.6...
/nix/store/06nc07vdvq1s2rmvd3lcffw09v391i4v-libu2f-server-1.1.0
/nix/store/060b4y11qfvx26lxnzll5yj8ifcvkkwz-pam_u2f-1.0.6
```

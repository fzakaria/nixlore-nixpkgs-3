From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-mw: 4.4.8 -> 4.4.9
Date: Sat, 10 Nov 2018 04:58:14 +0000
Message-ID: <50123.c437558578@nixpkgs.nixlore.dev>
In-Reply-To: <50123@nixpkgs.nixlore.dev>
References: <50123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50123#issuecomment-437558578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50123&attempt_id=5da0ec4d-33d9-4e90-a883-c84b061466a2)

Attempted: eid-mw

Partial log (click to expand)
```
shrinking /nix/store/jghbs7icghfyhbp0dz1jfzyv3kb3999j-eid-mw-4.4.9/bin/.eid-viewer-wrapped
shrinking /nix/store/jghbs7icghfyhbp0dz1jfzyv3kb3999j-eid-mw-4.4.9/lib/libbeidpkcs11.so.0.0.0
shrinking /nix/store/jghbs7icghfyhbp0dz1jfzyv3kb3999j-eid-mw-4.4.9/lib/libeidviewer.so.0.1.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/jghbs7icghfyhbp0dz1jfzyv3kb3999j-eid-mw-4.4.9
stripping (with command strip and flags -S) in /nix/store/jghbs7icghfyhbp0dz1jfzyv3kb3999j-eid-mw-4.4.9/lib  /nix/store/jghbs7icghfyhbp0dz1jfzyv3kb3999j-eid-mw-4.4.9/libexec  /nix/store/jghbs7icghfyhbp0dz1jfzyv3kb3999j-eid-mw-4.4.9/bin
patching script interpreter paths in /nix/store/jghbs7icghfyhbp0dz1jfzyv3kb3999j-eid-mw-4.4.9
/nix/store/jghbs7icghfyhbp0dz1jfzyv3kb3999j-eid-mw-4.4.9/bin/eid-nssdb: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/jghbs7icghfyhbp0dz1jfzyv3kb3999j-eid-mw-4.4.9/bin/beid-update-nssdb: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/jghbs7icghfyhbp0dz1jfzyv3kb3999j-eid-mw-4.4.9...
```

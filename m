From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vala=5F0=5F38:_0.38.4_=E2=86=92_0.38.8?=
Date: Wed, 28 Mar 2018 10:33:45 +0000
Message-ID: <36469.c376840211@nixpkgs.nixlore.dev>
In-Reply-To: <36469@nixpkgs.nixlore.dev>
References: <36469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36469#issuecomment-376840211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36469&attempt_id=601638e9-2555-42b7-bcb1-fe0e03a7dd3e)

Attempted: vala_0_38

Partial log (click to expand)
```
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rq5g7zppc8jb20fks4zbpbsvl89d3443-vala-0.38.8/lib  /nix/store/rq5g7zppc8jb20fks4zbpbsvl89d3443-vala-0.38.8/bin
patching script interpreter paths in /nix/store/rq5g7zppc8jb20fks4zbpbsvl89d3443-vala-0.38.8
/nix/store/rq5g7zppc8jb20fks4zbpbsvl89d3443-vala-0.38.8/bin/vala-gen-introspect-0.38: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/rq5g7zppc8jb20fks4zbpbsvl89d3443-vala-0.38.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/1xrv38hvghkfnzqj66n4ikm1ikmz0rjy-vala-0.38.8-devdoc
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1xrv38hvghkfnzqj66n4ikm1ikmz0rjy-vala-0.38.8-devdoc
checking for references to /build in /nix/store/1xrv38hvghkfnzqj66n4ikm1ikmz0rjy-vala-0.38.8-devdoc...
/nix/store/rq5g7zppc8jb20fks4zbpbsvl89d3443-vala-0.38.8
```

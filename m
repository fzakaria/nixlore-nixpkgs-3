From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vala=5F0=5F38:_0.38.4_=E2=86=92_0.38.8?=
Date: Thu, 08 Mar 2018 01:34:02 +0000
Message-ID: <36469.c371347168@nixpkgs.nixlore.dev>
In-Reply-To: <36469@nixpkgs.nixlore.dev>
References: <36469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36469#issuecomment-371347168
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36469&attempt_id=14f8fb3f-c029-41a6-bc1c-9a4a58ab84ef)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z2m7wnfr13lqfiq5mikpws3gb27m6ac7-vala-0.38.8/lib  /nix/store/z2m7wnfr13lqfiq5mikpws3gb27m6ac7-vala-0.38.8/bin
patching script interpreter paths in /nix/store/z2m7wnfr13lqfiq5mikpws3gb27m6ac7-vala-0.38.8
/nix/store/z2m7wnfr13lqfiq5mikpws3gb27m6ac7-vala-0.38.8/bin/vala-gen-introspect-0.38: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/z2m7wnfr13lqfiq5mikpws3gb27m6ac7-vala-0.38.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/bafmcfxmlmphikgksb56vl1slqn2arxn-vala-0.38.8-devdoc
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/bafmcfxmlmphikgksb56vl1slqn2arxn-vala-0.38.8-devdoc
checking for references to /build in /nix/store/bafmcfxmlmphikgksb56vl1slqn2arxn-vala-0.38.8-devdoc...
/nix/store/z2m7wnfr13lqfiq5mikpws3gb27m6ac7-vala-0.38.8
```

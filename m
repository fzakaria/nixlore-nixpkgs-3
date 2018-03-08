From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldb_4: fix w/gcc7
Date: Thu, 08 Mar 2018 00:25:08 +0000
Message-ID: <36463.c371334060@nixpkgs.nixlore.dev>
In-Reply-To: <36463@nixpkgs.nixlore.dev>
References: <36463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36463#issuecomment-371334060
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36463&attempt_id=8cc37445-344e-4ee0-97c9-3f4e62b69760)

Partial log (click to expand)
```
shrinking /nix/store/vfn629iq9h946lif592h7gq2h7j6a30v-lldb-4.0.1/bin/lldb-4.0.1
shrinking /nix/store/vfn629iq9h946lif592h7gq2h7j6a30v-lldb-4.0.1/bin/lldb-argdumper
shrinking /nix/store/vfn629iq9h946lif592h7gq2h7j6a30v-lldb-4.0.1/lib/liblldb.so.4.0.1
shrinking /nix/store/vfn629iq9h946lif592h7gq2h7j6a30v-lldb-4.0.1/lib/python2.7/site-packages/readline.so
gzipping man pages under /nix/store/vfn629iq9h946lif592h7gq2h7j6a30v-lldb-4.0.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vfn629iq9h946lif592h7gq2h7j6a30v-lldb-4.0.1/lib  /nix/store/vfn629iq9h946lif592h7gq2h7j6a30v-lldb-4.0.1/bin
patching script interpreter paths in /nix/store/vfn629iq9h946lif592h7gq2h7j6a30v-lldb-4.0.1
checking for references to /build in /nix/store/vfn629iq9h946lif592h7gq2h7j6a30v-lldb-4.0.1...
/nix/store/vfn629iq9h946lif592h7gq2h7j6a30v-lldb-4.0.1
```

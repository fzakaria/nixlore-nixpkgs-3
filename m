From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vala=5F0=5F38:_0.38.4_=E2=86=92_0.38.8?=
Date: Thu, 08 Mar 2018 01:26:13 +0000
Message-ID: <36469.c371345667@nixpkgs.nixlore.dev>
In-Reply-To: <36469@nixpkgs.nixlore.dev>
References: <36469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36469#issuecomment-371345667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36469&attempt_id=2ea2f7aa-4ed8-4f4c-a4a2-006425f3adba)

Partial log (click to expand)
```
Patching '/nix/store/7dq3df23x8z1ahdr2daq0ifcbh7hpniv-vala-0.38.8/lib/pkgconfig/vapigen-0.38.pc' includedir to output /nix/store/7dq3df23x8z1ahdr2daq0ifcbh7hpniv-vala-0.38.8
Patching '/nix/store/7dq3df23x8z1ahdr2daq0ifcbh7hpniv-vala-0.38.8/lib/pkgconfig/vapigen.pc' includedir to output /nix/store/7dq3df23x8z1ahdr2daq0ifcbh7hpniv-vala-0.38.8
gzipping man pages under /nix/store/7dq3df23x8z1ahdr2daq0ifcbh7hpniv-vala-0.38.8/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7dq3df23x8z1ahdr2daq0ifcbh7hpniv-vala-0.38.8/lib  /nix/store/7dq3df23x8z1ahdr2daq0ifcbh7hpniv-vala-0.38.8/bin
patching script interpreter paths in /nix/store/7dq3df23x8z1ahdr2daq0ifcbh7hpniv-vala-0.38.8
/nix/store/7dq3df23x8z1ahdr2daq0ifcbh7hpniv-vala-0.38.8/bin/vala-gen-introspect-0.38: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/pxgqik85jcafv3pmj36p2jsk7spmk6vg-vala-0.38.8-devdoc
/nix/store/7dq3df23x8z1ahdr2daq0ifcbh7hpniv-vala-0.38.8
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbs: 1.8 -> 1.12
Date: Fri, 31 Aug 2018 20:07:48 +0000
Message-ID: <45877.c417776004@nixpkgs.nixlore.dev>
In-Reply-To: <45877@nixpkgs.nixlore.dev>
References: <45877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45877#issuecomment-417776004
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45877&attempt_id=e127bdd1-0973-491b-91f6-33f7b80f9944)

Attempted: qbs

Partial log (click to expand)
```
shrinking /nix/store/zrl9cdlm15a2j99gsb15mqzdqigjillc-qbs-1.12/bin/qbs-create-project
shrinking /nix/store/zrl9cdlm15a2j99gsb15mqzdqigjillc-qbs-1.12/bin/qbs
gzipping man pages under /nix/store/zrl9cdlm15a2j99gsb15mqzdqigjillc-qbs-1.12/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zrl9cdlm15a2j99gsb15mqzdqigjillc-qbs-1.12/lib  /nix/store/zrl9cdlm15a2j99gsb15mqzdqigjillc-qbs-1.12/libexec  /nix/store/zrl9cdlm15a2j99gsb15mqzdqigjillc-qbs-1.12/bin
patching script interpreter paths in /nix/store/zrl9cdlm15a2j99gsb15mqzdqigjillc-qbs-1.12
checking for references to /build in /nix/store/zrl9cdlm15a2j99gsb15mqzdqigjillc-qbs-1.12...
postPatchMkspecs
postPatchMkspecs
/nix/store/zrl9cdlm15a2j99gsb15mqzdqigjillc-qbs-1.12
```

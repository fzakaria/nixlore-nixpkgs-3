From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmol: 14.29.17 -> 14.29.19
Date: Fri, 07 Sep 2018 03:06:47 +0000
Message-ID: <46268.c419307734@nixpkgs.nixlore.dev>
In-Reply-To: <46268@nixpkgs.nixlore.dev>
References: <46268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46268#issuecomment-419307734
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46268&attempt_id=23fc5a52-85cb-49ba-a79e-8ffc404474a3)

Attempted: jmol

Partial log (click to expand)
```
  inflating: /nix/store/yax7yc2krh7cxcnhvvgr6fsn176r67wa-jmol-14.29.19/share/jsmol/validation.htm
  inflating: /nix/store/yax7yc2krh7cxcnhvvgr6fsn176r67wa-jmol-14.29.19/share/jsmol/vibrate.htm
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yax7yc2krh7cxcnhvvgr6fsn176r67wa-jmol-14.29.19
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yax7yc2krh7cxcnhvvgr6fsn176r67wa-jmol-14.29.19/bin
patching script interpreter paths in /nix/store/yax7yc2krh7cxcnhvvgr6fsn176r67wa-jmol-14.29.19
/nix/store/yax7yc2krh7cxcnhvvgr6fsn176r67wa-jmol-14.29.19/share/jmol/jmol.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/yax7yc2krh7cxcnhvvgr6fsn176r67wa-jmol-14.29.19/bin/jmol: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/yax7yc2krh7cxcnhvvgr6fsn176r67wa-jmol-14.29.19...
```

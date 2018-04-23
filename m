From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abootimg: init at 0.6
Date: Mon, 23 Apr 2018 12:04:58 +0000
Message-ID: <39362.c383551449@nixpkgs.nixlore.dev>
In-Reply-To: <39362@nixpkgs.nixlore.dev>
References: <39362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39362#issuecomment-383551449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39362&attempt_id=9941ed27-8b70-49ea-8e5e-03bbc92e53ef)

Attempted: abootimg

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/fsmwy29xskl1prxfsi574apivr13kwx1-abootimg-0.6
shrinking /nix/store/fsmwy29xskl1prxfsi574apivr13kwx1-abootimg-0.6/bin/abootimg
gzipping man pages under /nix/store/fsmwy29xskl1prxfsi574apivr13kwx1-abootimg-0.6/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fsmwy29xskl1prxfsi574apivr13kwx1-abootimg-0.6/bin
patching script interpreter paths in /nix/store/fsmwy29xskl1prxfsi574apivr13kwx1-abootimg-0.6
/nix/store/fsmwy29xskl1prxfsi574apivr13kwx1-abootimg-0.6/bin/.abootimg-unpack-initrd-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/fsmwy29xskl1prxfsi574apivr13kwx1-abootimg-0.6/bin/.abootimg-pack-initrd-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/fsmwy29xskl1prxfsi574apivr13kwx1-abootimg-0.6...
/nix/store/fsmwy29xskl1prxfsi574apivr13kwx1-abootimg-0.6
```

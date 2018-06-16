From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lf: 4 -> 5
Date: Sat, 16 Jun 2018 21:30:04 +0000
Message-ID: <42112.c397839870@nixpkgs.nixlore.dev>
In-Reply-To: <42112@nixpkgs.nixlore.dev>
References: <42112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42112#issuecomment-397839870
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42112&attempt_id=ba0c79f5-fc1d-46ce-b053-a16c25047bd5)

Attempted: lf

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/cpwc95j47vm5phjxxxipdrbbm5awkzd6-lf-5-bin/bin
patching script interpreter paths in /nix/store/cpwc95j47vm5phjxxxipdrbbm5awkzd6-lf-5-bin
checking for references to /build in /nix/store/cpwc95j47vm5phjxxxipdrbbm5awkzd6-lf-5-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/assbygryjiyanw17m0xshpflzq3kkvi2-lf-5
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/assbygryjiyanw17m0xshpflzq3kkvi2-lf-5
/nix/store/assbygryjiyanw17m0xshpflzq3kkvi2-lf-5/share/go/src/github.com/gokcehan/lf/gen/docstring.sh: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/assbygryjiyanw17m0xshpflzq3kkvi2-lf-5/share/go/src/github.com/gokcehan/lf/gen/xbuild.sh: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/assbygryjiyanw17m0xshpflzq3kkvi2-lf-5...
/nix/store/cpwc95j47vm5phjxxxipdrbbm5awkzd6-lf-5-bin
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npth: 1.5 -> 1.6
Date: Wed, 18 Jul 2018 19:24:17 +0000
Message-ID: <43745.c406045852@nixpkgs.nixlore.dev>
In-Reply-To: <43745@nixpkgs.nixlore.dev>
References: <43745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43745#issuecomment-406045852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43745&attempt_id=245e8e14-423d-4532-ac0e-6757c2c079d4)

Attempted: npth

Partial log (click to expand)
```
make[1]: Leaving directory '/build/npth-1.6'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rc7x72wm6r6wkcnhwlmfaggya1d06jsn-npth-1.6
shrinking /nix/store/rc7x72wm6r6wkcnhwlmfaggya1d06jsn-npth-1.6/lib/libnpth.so.0.1.2
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rc7x72wm6r6wkcnhwlmfaggya1d06jsn-npth-1.6/lib  /nix/store/rc7x72wm6r6wkcnhwlmfaggya1d06jsn-npth-1.6/bin
patching script interpreter paths in /nix/store/rc7x72wm6r6wkcnhwlmfaggya1d06jsn-npth-1.6
/nix/store/rc7x72wm6r6wkcnhwlmfaggya1d06jsn-npth-1.6/bin/npth-config: interpreter directive changed from "/bin/sh" to "/nix/store/xlv8nwq2cbxm2yancb3yk3424ziyb91q-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/rc7x72wm6r6wkcnhwlmfaggya1d06jsn-npth-1.6...
/nix/store/rc7x72wm6r6wkcnhwlmfaggya1d06jsn-npth-1.6
```

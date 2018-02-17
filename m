From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memo: refactoring dependency paths
Date: Sat, 17 Feb 2018 13:02:46 +0000
Message-ID: <34867.c366440147@nixpkgs.nixlore.dev>
In-Reply-To: <34867@nixpkgs.nixlore.dev>
References: <34867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34867#issuecomment-366440147
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34867&attempt_id=a0fff591-7326-4c29-81de-2a733ab63cf2)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/va1hdpvmlb8k2438cvvpmn8iqbzzrmvj-memo-0.2
gzipping man pages under /nix/store/va1hdpvmlb8k2438cvvpmn8iqbzzrmvj-memo-0.2/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/va1hdpvmlb8k2438cvvpmn8iqbzzrmvj-memo-0.2/bin
patching script interpreter paths in /nix/store/va1hdpvmlb8k2438cvvpmn8iqbzzrmvj-memo-0.2
/nix/store/va1hdpvmlb8k2438cvvpmn8iqbzzrmvj-memo-0.2/bin/memo: interpreter directive changed from "/bin/bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/va1hdpvmlb8k2438cvvpmn8iqbzzrmvj-memo-0.2...
/nix/store/va1hdpvmlb8k2438cvvpmn8iqbzzrmvj-memo-0.2
```

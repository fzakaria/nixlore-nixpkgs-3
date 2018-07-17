From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.29.0 -> 1.29.1
Date: Tue, 17 Jul 2018 01:59:26 +0000
Message-ID: <43647.c405434946@nixpkgs.nixlore.dev>
In-Reply-To: <43647@nixpkgs.nixlore.dev>
References: <43647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43647#issuecomment-405434946
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43647&attempt_id=e261334b-0ed4-4e68-80d1-4100320fcb4d)

Attempted: busybox

Partial log (click to expand)
```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w0jq6fimw99610wmk29flh51d848m2qk-busybox-1.29.1
shrinking /nix/store/w0jq6fimw99610wmk29flh51d848m2qk-busybox-1.29.1/bin/busybox
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w0jq6fimw99610wmk29flh51d848m2qk-busybox-1.29.1/bin  /nix/store/w0jq6fimw99610wmk29flh51d848m2qk-busybox-1.29.1/sbin
patching script interpreter paths in /nix/store/w0jq6fimw99610wmk29flh51d848m2qk-busybox-1.29.1
checking for references to /build in /nix/store/w0jq6fimw99610wmk29flh51d848m2qk-busybox-1.29.1...
moving /nix/store/w0jq6fimw99610wmk29flh51d848m2qk-busybox-1.29.1/sbin/* to /nix/store/w0jq6fimw99610wmk29flh51d848m2qk-busybox-1.29.1/bin
/nix/store/w0jq6fimw99610wmk29flh51d848m2qk-busybox-1.29.1
```

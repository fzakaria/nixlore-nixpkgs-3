From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-gc: init at 0.1.6
Date: Mon, 13 Aug 2018 06:10:13 +0000
Message-ID: <44968.c412417180@nixpkgs.nixlore.dev>
In-Reply-To: <44968@nixpkgs.nixlore.dev>
References: <44968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44968#issuecomment-412417180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44968&attempt_id=397a5f3f-4127-4437-9c5a-400d42329987)

Attempted: wasm-gc

Partial log (click to expand)
```

installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q7zglljw5idpfvyqqn4hq3v5s2dblyrz-wasm-gc-0.1.6
shrinking /nix/store/q7zglljw5idpfvyqqn4hq3v5s2dblyrz-wasm-gc-0.1.6/bin/wasm-gc
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q7zglljw5idpfvyqqn4hq3v5s2dblyrz-wasm-gc-0.1.6/bin
patching script interpreter paths in /nix/store/q7zglljw5idpfvyqqn4hq3v5s2dblyrz-wasm-gc-0.1.6
checking for references to /build in /nix/store/q7zglljw5idpfvyqqn4hq3v5s2dblyrz-wasm-gc-0.1.6...
/nix/store/q7zglljw5idpfvyqqn4hq3v5s2dblyrz-wasm-gc-0.1.6
```

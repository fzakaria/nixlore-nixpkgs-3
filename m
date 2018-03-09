From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.151 -> 0.8.716
Date: Fri, 09 Mar 2018 04:30:13 +0000
Message-ID: <36601.c371710476@nixpkgs.nixlore.dev>
In-Reply-To: <36601@nixpkgs.nixlore.dev>
References: <36601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36601#issuecomment-371710476
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36601&attempt_id=2723ce9c-f99a-457e-a25b-c2a5fe34528e)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/j1arij5hyi6b28sg3hf08k4s81nz26bz-jackett-0.8.716
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/j1arij5hyi6b28sg3hf08k4s81nz26bz-jackett-0.8.716/bin 
patching script interpreter paths in /nix/store/j1arij5hyi6b28sg3hf08k4s81nz26bz-jackett-0.8.716
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/j1arij5hyi6b28sg3hf08k4s81nz26bz-jackett-0.8.716/share/jackett-0.8.716/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-jackett-0.8.716.drv-0 in /nix/store/j1arij5hyi6b28sg3hf08k4s81nz26bz-jackett-0.8.716...
/nix/store/j1arij5hyi6b28sg3hf08k4s81nz26bz-jackett-0.8.716
```

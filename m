From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.10.160 -> 0.10.198
Date: Thu, 20 Sep 2018 18:22:53 +0000
Message-ID: <47026.c423284591@nixpkgs.nixlore.dev>
In-Reply-To: <47026@nixpkgs.nixlore.dev>
References: <47026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47026#issuecomment-423284591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47026&attempt_id=9f86100c-b5b0-4d9c-98fe-2b234cb90b11)

Attempted: jackett

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6jng18lgyiqg0f4si7c8yjy03dlqdb5z-jackett-0.10.198/bin
patching script interpreter paths in /nix/store/6jng18lgyiqg0f4si7c8yjy03dlqdb5z-jackett-0.10.198
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
head: /nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
error writing 'standard output': Broken pipe
/nix/store/6jng18lgyiqg0f4si7c8yjy03dlqdb5z-jackett-0.10.198/share/jackett-0.10.198/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/6jng18lgyiqg0f4si7c8yjy03dlqdb5z-jackett-0.10.198...
/nix/store/6jng18lgyiqg0f4si7c8yjy03dlqdb5z-jackett-0.10.198
```

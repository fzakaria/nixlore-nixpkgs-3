From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynis: 2.6.8 -> 2.6.9
Date: Thu, 20 Sep 2018 17:19:01 +0000
Message-ID: <47015.c423264266@nixpkgs.nixlore.dev>
In-Reply-To: <47015@nixpkgs.nixlore.dev>
References: <47015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47015#issuecomment-423264266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47015&attempt_id=d239c647-ce29-473c-8223-80c983268de6)

Attempted: lynis

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zk32iiqh83w68am0pa80q0yrknz92mq2-lynis-2.6.9
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zk32iiqh83w68am0pa80q0yrknz92mq2-lynis-2.6.9/bin
patching script interpreter paths in /nix/store/zk32iiqh83w68am0pa80q0yrknz92mq2-lynis-2.6.9
/nix/store/zk32iiqh83w68am0pa80q0yrknz92mq2-lynis-2.6.9/bin/.lynis-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/zk32iiqh83w68am0pa80q0yrknz92mq2-lynis-2.6.9...
/nix/store/zk32iiqh83w68am0pa80q0yrknz92mq2-lynis-2.6.9
```

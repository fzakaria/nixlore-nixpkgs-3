From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confluent: init at 4.1.1-2.11
Date: Wed, 01 Aug 2018 19:26:28 +0000
Message-ID: <43137.c409692984@nixpkgs.nixlore.dev>
In-Reply-To: <43137@nixpkgs.nixlore.dev>
References: <43137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43137#issuecomment-409692984
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43137&attempt_id=5b118202-6548-4909-b60d-3e055273d741)

Attempted: confluent

Partial log (click to expand)
```
/nix/store/bnpr3is92bjzxc78a5gbjkg91i9ymhc4-confluent-4.1.1-2.11/bin/ksql-server-start: interpreter directive changed from "/bin/bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
/nix/store/bnpr3is92bjzxc78a5gbjkg91i9ymhc4-confluent-4.1.1-2.11/bin/kafka-configs: interpreter directive changed from "/bin/bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
/nix/store/bnpr3is92bjzxc78a5gbjkg91i9ymhc4-confluent-4.1.1-2.11/bin/connect-distributed: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bnpr3is92bjzxc78a5gbjkg91i9ymhc4-confluent-4.1.1-2.11
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bnpr3is92bjzxc78a5gbjkg91i9ymhc4-confluent-4.1.1-2.11/bin 
patching script interpreter paths in /nix/store/bnpr3is92bjzxc78a5gbjkg91i9ymhc4-confluent-4.1.1-2.11
checking for references to /tmp/nix-build-confluent-4.1.1-2.11.drv-0 in /nix/store/bnpr3is92bjzxc78a5gbjkg91i9ymhc4-confluent-4.1.1-2.11...
/nix/store/bnpr3is92bjzxc78a5gbjkg91i9ymhc4-confluent-4.1.1-2.11
```

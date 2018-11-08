From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-agents: init at 1.0.1
Date: Thu, 08 Nov 2018 05:14:09 +0000
Message-ID: <49892.c436875755@nixpkgs.nixlore.dev>
In-Reply-To: <49892@nixpkgs.nixlore.dev>
References: <49892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49892#issuecomment-436875755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49892&attempt_id=d8769487-3672-47af-8ba1-9327bdd37904)

Attempted: ssh-agents

Partial log (click to expand)
```
Nothing to build, please invoke the install target
installing
install flags: SHELL=/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash PREFIX=\$\(out\) install
install -Dm755 bin/ssh-agents /nix/store/lg5fnr9rw4f8p98qvk9461xm41sf9xqv-ssh-agents-1.0.1/bin/ssh-agents
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lg5fnr9rw4f8p98qvk9461xm41sf9xqv-ssh-agents-1.0.1
patching script interpreter paths in /nix/store/lg5fnr9rw4f8p98qvk9461xm41sf9xqv-ssh-agents-1.0.1
/nix/store/lg5fnr9rw4f8p98qvk9461xm41sf9xqv-ssh-agents-1.0.1/bin/ssh-agents: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/lg5fnr9rw4f8p98qvk9461xm41sf9xqv-ssh-agents-1.0.1...
/nix/store/lg5fnr9rw4f8p98qvk9461xm41sf9xqv-ssh-agents-1.0.1
```

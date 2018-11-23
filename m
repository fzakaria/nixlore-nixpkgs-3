From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-agents: init at 1.0.1
Date: Fri, 23 Nov 2018 21:15:19 +0000
Message-ID: <49892.c441318670@nixpkgs.nixlore.dev>
In-Reply-To: <49892@nixpkgs.nixlore.dev>
References: <49892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49892#issuecomment-441318670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49892&attempt_id=0d0da4f5-8423-4279-b7a9-096e8b011f57)

Attempted: ssh-agents

Partial log (click to expand)
```
Nothing to build, please invoke the install target
installing
install flags: SHELL=/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/bash PREFIX=\$\(out\) install
install -Dm755 bin/ssh-agents /nix/store/pzlvs0rj0gb8if25jjzm4iky9zj9xrdf-ssh-agents-1.0.1/bin/ssh-agents
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pzlvs0rj0gb8if25jjzm4iky9zj9xrdf-ssh-agents-1.0.1
patching script interpreter paths in /nix/store/pzlvs0rj0gb8if25jjzm4iky9zj9xrdf-ssh-agents-1.0.1
/nix/store/pzlvs0rj0gb8if25jjzm4iky9zj9xrdf-ssh-agents-1.0.1/bin/ssh-agents: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/pzlvs0rj0gb8if25jjzm4iky9zj9xrdf-ssh-agents-1.0.1...
/nix/store/pzlvs0rj0gb8if25jjzm4iky9zj9xrdf-ssh-agents-1.0.1
```

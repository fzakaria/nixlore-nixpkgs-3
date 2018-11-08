From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-agents: init at 1.0.1
Date: Thu, 08 Nov 2018 00:14:42 +0000
Message-ID: <49892.c436825601@nixpkgs.nixlore.dev>
In-Reply-To: <49892@nixpkgs.nixlore.dev>
References: <49892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49892#issuecomment-436825601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49892&attempt_id=2fce4715-73b1-4ece-a8ce-4680991afa88)

Attempted: ssh-agents

Partial log (click to expand)
```
Nothing to build, please invoke the install target
installing
install flags: SHELL=/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash PREFIX=\$\(out\) install
install -Dm755 bin/ssh-agents /nix/store/5na6l4ykwsrvjp6ciladmr64q2jbl9ya-ssh-agents-1.0.0/bin/ssh-agents
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5na6l4ykwsrvjp6ciladmr64q2jbl9ya-ssh-agents-1.0.0
patching script interpreter paths in /nix/store/5na6l4ykwsrvjp6ciladmr64q2jbl9ya-ssh-agents-1.0.0
/nix/store/5na6l4ykwsrvjp6ciladmr64q2jbl9ya-ssh-agents-1.0.0/bin/ssh-agents: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/5na6l4ykwsrvjp6ciladmr64q2jbl9ya-ssh-agents-1.0.0...
/nix/store/5na6l4ykwsrvjp6ciladmr64q2jbl9ya-ssh-agents-1.0.0
```

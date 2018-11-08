From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-agents: init at 1.0.1
Date: Thu, 08 Nov 2018 05:14:13 +0000
Message-ID: <49892.c436875769@nixpkgs.nixlore.dev>
In-Reply-To: <49892@nixpkgs.nixlore.dev>
References: <49892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49892#issuecomment-436875769
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49892&attempt_id=d475f8bf-66f9-44be-ab58-297fcf515c82)

Attempted: ssh-agents

Partial log (click to expand)
```
Nothing to build, please invoke the install target
installing
install flags: SHELL=/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash PREFIX=\$\(out\) install
install -Dm755 bin/ssh-agents /nix/store/s27pnpdc4mgwa1h7634f3rbl7h036ici-ssh-agents-1.0.1/bin/ssh-agents
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s27pnpdc4mgwa1h7634f3rbl7h036ici-ssh-agents-1.0.1
patching script interpreter paths in /nix/store/s27pnpdc4mgwa1h7634f3rbl7h036ici-ssh-agents-1.0.1
/nix/store/s27pnpdc4mgwa1h7634f3rbl7h036ici-ssh-agents-1.0.1/bin/ssh-agents: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/s27pnpdc4mgwa1h7634f3rbl7h036ici-ssh-agents-1.0.1...
/nix/store/s27pnpdc4mgwa1h7634f3rbl7h036ici-ssh-agents-1.0.1
```

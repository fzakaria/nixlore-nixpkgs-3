From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-agents: init at 1.0.1
Date: Fri, 23 Nov 2018 21:16:30 +0000
Message-ID: <49892.c441318774@nixpkgs.nixlore.dev>
In-Reply-To: <49892@nixpkgs.nixlore.dev>
References: <49892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49892#issuecomment-441318774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49892&attempt_id=876888ce-f1ab-49c3-8851-b5c9f75dbf1c)

Attempted: ssh-agents

Partial log (click to expand)
```
Nothing to build, please invoke the install target
installing
install flags: SHELL=/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/bash PREFIX=\$\(out\) install
install -Dm755 bin/ssh-agents /nix/store/dnz7wf016jmwxi2q0q2bw2i5xm2mfdj4-ssh-agents-1.0.1/bin/ssh-agents
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dnz7wf016jmwxi2q0q2bw2i5xm2mfdj4-ssh-agents-1.0.1
patching script interpreter paths in /nix/store/dnz7wf016jmwxi2q0q2bw2i5xm2mfdj4-ssh-agents-1.0.1
/nix/store/dnz7wf016jmwxi2q0q2bw2i5xm2mfdj4-ssh-agents-1.0.1/bin/ssh-agents: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/dnz7wf016jmwxi2q0q2bw2i5xm2mfdj4-ssh-agents-1.0.1...
/nix/store/dnz7wf016jmwxi2q0q2bw2i5xm2mfdj4-ssh-agents-1.0.1
```

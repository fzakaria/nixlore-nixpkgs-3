From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] policycoreutils: build with gcc6
Date: Thu, 15 Mar 2018 21:53:07 +0000
Message-ID: <37148.c373534846@nixpkgs.nixlore.dev>
In-Reply-To: <37148@nixpkgs.nixlore.dev>
References: <37148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37148#issuecomment-373534846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37148&attempt_id=0c28e2eb-449c-4166-b08a-86853ca7754e)

Attempted: policycoreutils

Partial log (click to expand)
```
/nix/store/jyhrsg3ldbqzcy0jmhqg0vsw4584zv73-policycoreutils-2.4/bin/system-config-selinux: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/jyhrsg3ldbqzcy0jmhqg0vsw4584zv73-policycoreutils-2.4/lib/python2.7/site-packages/seobject.py: interpreter directive changed from " /usr/bin/python -Es" to "/nix/store/5crgsfgy8n7v50hrihx4mhxdqa01nrmw-python-2.7.14/bin/python -Es"
/nix/store/jyhrsg3ldbqzcy0jmhqg0vsw4584zv73-policycoreutils-2.4/share/sandbox/start: interpreter directive changed from " /usr/bin/python -Es" to "/nix/store/5crgsfgy8n7v50hrihx4mhxdqa01nrmw-python-2.7.14/bin/python -Es"
/nix/store/jyhrsg3ldbqzcy0jmhqg0vsw4584zv73-policycoreutils-2.4/share/sandbox/sandboxX.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/jyhrsg3ldbqzcy0jmhqg0vsw4584zv73-policycoreutils-2.4/share/system-config-selinux/polgengui.py: interpreter directive changed from "/usr/bin/python -Es" to "/nix/store/5crgsfgy8n7v50hrihx4mhxdqa01nrmw-python-2.7.14/bin/python -Es"
/nix/store/jyhrsg3ldbqzcy0jmhqg0vsw4584zv73-policycoreutils-2.4/share/system-config-selinux/system-config-selinux.py: interpreter directive changed from "/usr/bin/python -Es" to "/nix/store/5crgsfgy8n7v50hrihx4mhxdqa01nrmw-python-2.7.14/bin/python -Es"
/nix/store/jyhrsg3ldbqzcy0jmhqg0vsw4584zv73-policycoreutils-2.4/share/system-config-selinux/selinux_server.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/5crgsfgy8n7v50hrihx4mhxdqa01nrmw-python-2.7.14/bin/python"
checking for references to /build in /nix/store/jyhrsg3ldbqzcy0jmhqg0vsw4584zv73-policycoreutils-2.4...
moving /nix/store/jyhrsg3ldbqzcy0jmhqg0vsw4584zv73-policycoreutils-2.4/sbin/* to /nix/store/jyhrsg3ldbqzcy0jmhqg0vsw4584zv73-policycoreutils-2.4/bin
/nix/store/jyhrsg3ldbqzcy0jmhqg0vsw4584zv73-policycoreutils-2.4
```

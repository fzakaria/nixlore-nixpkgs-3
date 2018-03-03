From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Openldap module declarative contents
Date: Sat, 03 Mar 2018 19:02:33 +0000
Message-ID: <36249.c370171508@nixpkgs.nixlore.dev>
In-Reply-To: <36249@nixpkgs.nixlore.dev>
References: <36249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36249#issuecomment-370171508
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36249&attempt_id=bf0fd2a1-db75-44ea-9076-84b0863213d0)

Partial log (click to expand)
```
   Loaded: loaded (/nix/store/fr6ms7ks7i7bw7fxi9b77wxcj3rw7q54-unit-openldap.service/openldap.service; enabled; vendor preset: enabled)
   Active: inactive (dead)
error: command `systemctl status openldap.service' did not succeed (exit code 3)
command `systemctl status openldap.service' did not succeed (exit code 3)
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/gp84f4znis7hrlqwg80yhmw4iv6a3034-vm-test-run-dovecot.drv' failed with exit code 255
[31;1merror:[0m build of '/nix/store/gp84f4znis7hrlqwg80yhmw4iv6a3034-vm-test-run-dovecot.drv' failed
```

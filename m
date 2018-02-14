From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add simple dockerTools test
Date: Wed, 14 Feb 2018 05:25:10 +0000
Message-ID: <34952.c365500037@nixpkgs.nixlore.dev>
In-Reply-To: <34952@nixpkgs.nixlore.dev>
References: <34952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34952#issuecomment-365500037
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34952&attempt_id=b798d178-a3f1-4c8f-ad19-694ab3e3e3b7)

Partial log (click to expand)
```
docker: running command: sync
docker# [   15.600959] dhcpcd[818]: docker0: deleting address fe80::42:52ff:fee4:1c09
docker# [   15.602702] dhcpcd[818]: veth4267e96: removing interface
docker: exit status 0
test script finished in 16.64s
cleaning up
killing docker (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-docker-tools.drv-0/vde1.ctl': Directory not empty
/nix/store/8v85mvffymyk7as0r67fm8fh60pr7nif-vm-test-run-docker-tools
```

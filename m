From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Mon, 27 Aug 2018 00:32:12 +0000
Message-ID: <39329.c416084742@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#issuecomment-416084742
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39329&attempt_id=4ba85492-d21c-408e-8293-7138f12449ca)

Attempted: tests.initrd-network-ssh.predictable

Partial log (click to expand)
```
client: exit status 1
client: running command: ping -c 1 server
client: exit status 1
client: running command: ping -c 1 server
client: exit status 1
client: running command: ping -c 1 server
client: exit status 1
client: running command: ping -c 1 server
building of '/nix/store/92cijh2iqx8c2ysmfpaqhaiw8j7zncfg-vm-test-run-initrd-network-sshpredictable.drv' timed out after 1800 seconds
error: build of '/nix/store/92cijh2iqx8c2ysmfpaqhaiw8j7zncfg-vm-test-run-initrd-network-sshpredictable.drv' failed
```

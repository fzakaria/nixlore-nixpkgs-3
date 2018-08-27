From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Mon, 27 Aug 2018 01:02:51 +0000
Message-ID: <39329.c416087071@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#issuecomment-416087071
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39329&attempt_id=d85315f9-a621-4f71-9542-c4bb9b384c2a)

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
building of '/nix/store/081zagf5asipv62a26vwjylhjykzr4wz-vm-test-run-initrd-network-sshpredictable.drv' timed out after 3600 seconds
error: build of '/nix/store/081zagf5asipv62a26vwjylhjykzr4wz-vm-test-run-initrd-network-sshpredictable.drv' failed
```

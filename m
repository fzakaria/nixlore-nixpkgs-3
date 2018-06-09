From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memcached: added simple set/get test
Date: Sat, 09 Jun 2018 00:13:00 +0000
Message-ID: <41731.c395923546@nixpkgs.nixlore.dev>
In-Reply-To: <41731@nixpkgs.nixlore.dev>
References: <41731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41731#issuecomment-395923546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41731&attempt_id=0151a780-eb5a-4b01-ac9e-c705caeae274)

Attempted: tests.memcached

Partial log (click to expand)
```
machine# [   12.462896] dhcpcd[702]: eth0: leased 10.0.2.15 for 86400 seconds
machine# [   12.623285] dhcpcd[702]: eth0: adding route to 10.0.2.0/24
machine# [   12.624995] dhcpcd[702]: eth0: adding default route via 10.0.2.2
machine: exit status 0
test script finished in 14.16s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/cizdjph9r9rig4nadp4cmrj4y3gk1k6g-vm-test-run-memcached
```

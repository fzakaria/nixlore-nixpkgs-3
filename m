From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [18.09] php: 7.2.10 -> 7.2.12, 7.1.22 -> 7.1.24 (CVE-2018-17082)
Date: Wed, 28 Nov 2018 00:47:05 +0000
Message-ID: <51092.c442275378@nixpkgs.nixlore.dev>
In-Reply-To: <51092@nixpkgs.nixlore.dev>
References: <51092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51092#issuecomment-442275378
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51092&attempt_id=5d6092cf-9d07-4fa8-a3e3-5a20f6fc1526)

Attempted: tests.elk, tests.owncloud

Partial log (click to expand)
```
web: exit status 1
syncing
web: running command: sync
web: exit status 0
test script finished in 67.18s
cleaning up
killing web (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/49ri20ffkrwsyq0nn94r4cacl6nw08kb-vm-test-run-owncloud
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: Unbreak initial database creation
Date: Sat, 24 Feb 2018 19:07:22 +0000
Message-ID: <35241.c368251636@nixpkgs.nixlore.dev>
In-Reply-To: <35241@nixpkgs.nixlore.dev>
References: <35241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35241#issuecomment-368251636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35241&attempt_id=43c20b35-6304-4eda-9b0f-2ebc8648afbf)

Partial log (click to expand)
```
syncing
master: running command: sync
master: exit status 0
test script finished in 33.87s
cleaning up
killing master (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/lvhgsmspmxi06f024xqa7h1cmvjfiah5-vm-test-run-mysql
/nix/store/xzjnhai33rkkc2axxhrf9xls9rp8rfw2-vm-test-run-mysql-backup
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: 7.2.11 -> 7.2.12, 7.1.23 -> 7.1.24 (CVE-2018-17082)
Date: Tue, 27 Nov 2018 02:40:44 +0000
Message-ID: <51091.c441876964@nixpkgs.nixlore.dev>
In-Reply-To: <51091@nixpkgs.nixlore.dev>
References: <51091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51091#issuecomment-441876964
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51091&attempt_id=43e51733-805d-4281-b330-f6147a9e4b3b)

Attempted: nixosTests.elk, nixosTests.owncloud

Partial log (click to expand)
```
web: exit status 1
syncing
web: running command: sync
web: exit status 0
test script finished in 60.55s
cleaning up
killing web (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/82ggvl159j2d2vzm4bqwmmhq4g031775-vm-test-run-owncloud
```

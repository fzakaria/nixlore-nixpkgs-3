From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Virtualisation
Date: Mon, 12 Mar 2018 09:27:25 +0000
Message-ID: <36850.c372243775@nixpkgs.nixlore.dev>
In-Reply-To: <36850@nixpkgs.nixlore.dev>
References: <36850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36850#issuecomment-372243775
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36850&attempt_id=2c46eaae-1509-47fa-af28-94e32df27b35)

Attempted: tests.nat.standalone

Partial log (click to expand)
```
test script finished in 53.06s
cleaning up
killing server (pid 652)
killing router (pid 640)
killing client (pid 628)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: vde_switch: Could not remove ctl dir '/build/vde2.ctl': Directory not emptyCould not remove ctl dir '/build/vde1.ctl': Directory not empty

/nix/store/ll8x38bcrsyzxghdjp7d7bzhqnfr5fyd-vm-test-run-natStandalone
```

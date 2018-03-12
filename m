From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Virtualisation
Date: Mon, 12 Mar 2018 09:15:34 +0000
Message-ID: <36850.c372240309@nixpkgs.nixlore.dev>
In-Reply-To: <36850@nixpkgs.nixlore.dev>
References: <36850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36850#issuecomment-372240309
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36850&attempt_id=b5508206-873e-4f79-b4e9-d80259a540ff)

Attempted: tests.nat.standalone

Partial log (click to expand)
```
test script finished in 54.95s
cleaning up
killing client (pid 628)
killing server (pid 652)
killing router (pid 639)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: vde_switch: Could not remove ctl dir '/build/vde2.ctl': Directory not emptyCould not remove ctl dir '/build/vde1.ctl': Directory not empty

/nix/store/pb8lhamsv6p8prc1zklqavf0z5v15hff-vm-test-run-natStandalone
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Virtualisation
Date: Mon, 12 Mar 2018 09:22:57 +0000
Message-ID: <36850.c372242411@nixpkgs.nixlore.dev>
In-Reply-To: <36850@nixpkgs.nixlore.dev>
References: <36850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36850#issuecomment-372242411
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36850&attempt_id=3f43b3dd-505f-4fc1-b5ca-ba2b7777d360)

Attempted: tests.nat.standalone

Partial log (click to expand)
```
test script finished in 33.61s
cleaning up
killing client (pid 594)
killing router (pid 605)
killing server (pid 616)
vde_switch: vde_switch: EOF on stdin, cleaning up and exiting
EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde2.ctl': Directory not empty
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/61gm8c0rjn29xz66kh13wpij8y1k9h0j-vm-test-run-natStandalone
```

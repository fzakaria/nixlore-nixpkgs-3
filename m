From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking-interfaces: add preferTempAddress option
Date: Sat, 17 Feb 2018 08:38:01 +0000
Message-ID: <34492.c366426749@nixpkgs.nixlore.dev>
In-Reply-To: <34492@nixpkgs.nixlore.dev>
References: <34492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34492#issuecomment-366426749
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34492&attempt_id=483fe48e-5ce8-4b87-bbe2-a38273c02261)

Partial log (click to expand)
```
client: exit status 0
router: running command: sync
router: exit status 0
test script finished in 21.01s
cleaning up
killing client (pid 593)
killing router (pid 604)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/6rf95k82iaf8q1z6vv4c5nzn2is7w4jn-vm-test-run-Privacy-Networking-Networkd
```

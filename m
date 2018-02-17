From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking-interfaces: add preferTempAddress option
Date: Sat, 17 Feb 2018 08:38:41 +0000
Message-ID: <34492.c366426781@nixpkgs.nixlore.dev>
In-Reply-To: <34492@nixpkgs.nixlore.dev>
References: <34492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34492#issuecomment-366426781
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34492&attempt_id=4b7da89b-6dbf-4a4f-af70-9de44052dee7)

Partial log (click to expand)
```
client: exit status 0
router: running command: sync
router: exit status 0
test script finished in 30.18s
cleaning up
killing client (pid 627)
killing router (pid 639)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/d37ic2bb19pald5j7m7z3a4k6rdm6j30-vm-test-run-Privacy-Networking-Networkd
```

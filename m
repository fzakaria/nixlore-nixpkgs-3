From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quagga service: fix service and re-enable test
Date: Tue, 03 Apr 2018 17:50:05 +0000
Message-ID: <37786.c378338255@nixpkgs.nixlore.dev>
In-Reply-To: <37786@nixpkgs.nixlore.dev>
References: <37786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37786#issuecomment-378338255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37786&attempt_id=04a228ba-b89f-42ca-958b-76a93e0cecbe)

Attempted: tests.quagga

Partial log (click to expand)
```
killing router2 (pid 641)
killing router1 (pid 653)
killing client (pid 665)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: vde_switch: vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not emptyCould not remove ctl dir '/build/vde2.ctl': Directory not emptyCould not remove ctl dir '/build/vde3.ctl': Directory not empty


/nix/store/91lgad2wibylj2m01gczk9ncx496mb1l-vm-test-run-quagga
```

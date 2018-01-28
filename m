From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable Kerberos by default for OpenSSH
Date: Sun, 28 Jan 2018 21:09:47 +0000
Message-ID: <34348.r92065793@nixpkgs.nixlore.dev>
In-Reply-To: <34348@nixpkgs.nixlore.dev>
References: <34348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34348#pullrequestreview-92065793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34348)

Partial log (click to expand)
```
server: exit status 0
2 out of 2 tests succeeded
test script finished in 18.78s
cleaning up
killing server_lazy (pid 593)
killing client (pid 604)
killing server (pid 614)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-openssh.drv-0/vde1.ctl': Directory not empty
/nix/store/77agy3j3wl4a70jyk27wnmdkkjivmz4j-vm-test-run-openssh
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nix-ssh-serve.nix: Use stable nix
Date: Mon, 01 Oct 2018 08:16:18 +0000
Message-ID: <47584.c425824626@nixpkgs.nixlore.dev>
In-Reply-To: <47584@nixpkgs.nixlore.dev>
References: <47584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47584#issuecomment-425824626
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47584&attempt_id=5f678f7c-2ba8-4621-9f56-1e68844e304f)

Attempted: tests.nix-ssh-serve

Partial log (click to expand)
```
server# [   36.466496] systemd[1]: Stopped User Manager for UID 104.
server# [   36.467764] systemd[1]: user-runtime-dir@104.service: Unit not needed anymore. Stopping.
client: exit status 0
test script finished in 37.85s
cleaning up
killing server (pid 631)
killing client (pid 643)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/vc3qyvd2hlgx8nrc7qx9hngsa5wb5w2k-vm-test-run-nix-ssh-serve
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/gnome3-gdm: fix broken test
Date: Sat, 21 Apr 2018 10:35:17 +0000
Message-ID: <39297.c383284123@nixpkgs.nixlore.dev>
In-Reply-To: <39297@nixpkgs.nixlore.dev>
References: <39297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39297#issuecomment-383284123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39297&attempt_id=8067170b-96d3-4b8d-a867-992196df230c)

Attempted: tests.gnome3-gdm

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 81.68s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/fvvjy82a5jmhv8bs6fp7224gnzg8y9yg-vm-test-run-gnome3-gdm
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: enhances separatedString's description.
Date: Fri, 12 Oct 2018 23:26:09 +0000
Message-ID: <48251.c429488550@nixpkgs.nixlore.dev>
In-Reply-To: <48251@nixpkgs.nixlore.dev>
References: <48251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48251#issuecomment-429488550
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48251&attempt_id=0616f7ec-e986-41c9-8bb6-00e2715e7164)

Attempted: tests.nghttpx

Partial log (click to expand)
```
webserver: running command: sync
webserver: exit status 0
test script finished in 89.45s
cleaning up
killing proxy (pid 631)
killing client (pid 643)
killing webserver (pid 657)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/gzakfih1cn93gfkcskk3k5l7yq9h7154-vm-test-run-nghttpx
```

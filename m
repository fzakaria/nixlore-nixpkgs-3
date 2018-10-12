From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: enhances separatedString's description.
Date: Fri, 12 Oct 2018 23:25:35 +0000
Message-ID: <48251.c429488481@nixpkgs.nixlore.dev>
In-Reply-To: <48251@nixpkgs.nixlore.dev>
References: <48251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48251#issuecomment-429488481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48251&attempt_id=9b72d2b4-7e4b-4598-beba-958c1cdfbad7)

Attempted: tests.nghttpx

Partial log (click to expand)
```
proxy: running command: sync
proxy: exit status 0
test script finished in 18.43s
cleaning up
killing webserver (pid 597)
killing client (pid 609)
killing proxy (pid 621)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/gqp7r01zv3asd40g1d7gcibf5vrzskk7-vm-test-run-nghttpx
```

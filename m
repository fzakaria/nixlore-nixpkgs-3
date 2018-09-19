From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: fix tmpfiles path
Date: Wed, 19 Sep 2018 14:07:09 +0000
Message-ID: <46886.c422817640@nixpkgs.nixlore.dev>
In-Reply-To: <46886@nixpkgs.nixlore.dev>
References: <46886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46886#issuecomment-422817640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46886&attempt_id=5d16f625-edb1-48a5-a48e-70524e6770d6)

Attempted: tests.gnome3

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 53.95s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/rvffy07ai4lpd080z9vkq70z2vggz4vs-vm-test-run-gnome3
```

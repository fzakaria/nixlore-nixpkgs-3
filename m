From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/wordpress: fix test
Date: Fri, 24 Aug 2018 13:35:47 +0000
Message-ID: <45582.c415760721@nixpkgs.nixlore.dev>
In-Reply-To: <45582@nixpkgs.nixlore.dev>
References: <45582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45582#issuecomment-415760721
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45582&attempt_id=4b8a8270-c0f2-4c9d-a33d-791dc5909f12)

Attempted: tests.wordpress

Partial log (click to expand)
```
web: exit status 1
syncing
web: running command: sync
web: exit status 0
test script finished in 31.51s
cleaning up
killing web (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/pk5xmgyds4wby3sy92il2n79grxr8afr-vm-test-run-wordpress
```

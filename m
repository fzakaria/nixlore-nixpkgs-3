From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.plasma5: Fixes OCR in sddm by providing a custom theme
Date: Thu, 21 Jun 2018 22:10:10 +0000
Message-ID: <42327.c399259297@nixpkgs.nixlore.dev>
In-Reply-To: <42327@nixpkgs.nixlore.dev>
References: <42327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42327#issuecomment-399259297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42327&attempt_id=fe8fb567-8a47-485d-b03c-965d12527ae4)

Attempted: tests.plasma5

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 119.12s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/vmynkx6wbnbg0jss9sx3f6fpmwyq5msk-vm-test-run-plasma5
```

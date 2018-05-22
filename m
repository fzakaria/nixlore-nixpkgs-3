From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-du: init at 0.1.1
Date: Tue, 22 May 2018 07:08:57 +0000
Message-ID: <40896.c390885806@nixpkgs.nixlore.dev>
In-Reply-To: <40896@nixpkgs.nixlore.dev>
References: <40896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40896#issuecomment-390885806
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40896&attempt_id=2647ff32-a6c7-46cc-a3c7-4b061385b5c8)

Attempted: nix-du

Partial log (click to expand)
```

failures:
    k2_1
    simple

test result: FAILED. 0 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out

error: test failed, to rerun pass '--test common'
builder for '/nix/store/20hs9n27y8yh0s0m63r0rw2ffr6s7gap-nix-du-0.1.1.drv' failed with exit code 101
[31;1merror:[0m build of '/nix/store/20hs9n27y8yh0s0m63r0rw2ffr6s7gap-nix-du-0.1.1.drv' failed
```

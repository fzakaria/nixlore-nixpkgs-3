From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-du: init at 0.1.1
Date: Tue, 22 May 2018 14:21:02 +0000
Message-ID: <40896.c391008529@nixpkgs.nixlore.dev>
In-Reply-To: <40896@nixpkgs.nixlore.dev>
References: <40896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40896#issuecomment-391008529
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40896&attempt_id=b71580d1-7ff5-45ce-8205-79981449237d)

Attempted: nix-du

Partial log (click to expand)
```

failures:
    k2_1
    simple

test result: FAILED. 0 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out

error: test failed, to rerun pass '--test common'
builder for '/nix/store/pdkb1jjg6zyf81an9nsvckvwspqgs8cw-nix-du-0.1.1.drv' failed with exit code 101
[31;1merror:[0m build of '/nix/store/pdkb1jjg6zyf81an9nsvckvwspqgs8cw-nix-du-0.1.1.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: 0.3.0 -> 0.3.2
Date: Mon, 07 May 2018 15:33:29 +0000
Message-ID: <40032.c387104393@nixpkgs.nixlore.dev>
In-Reply-To: <40032@nixpkgs.nixlore.dev>
References: <40032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40032#issuecomment-387104393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40032&attempt_id=be155e93-d059-46bd-a473-2069391b5bf6)

Attempted: sit

Partial log (click to expand)
```


failures:
    repository::tests::new_named_item_dup

test result: FAILED. 50 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out

error: test failed, to rerun pass '--lib'
builder for '/nix/store/54vb2y46sn5r1vap07lbfldnmfavcmza-sit-0.3.2.drv' failed with exit code 101
[31;1merror:[0m build of '/nix/store/54vb2y46sn5r1vap07lbfldnmfavcmza-sit-0.3.2.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-edit: 0.1.6 -> 0.3.0-beta.1
Date: Thu, 31 May 2018 07:52:47 +0000
Message-ID: <41301.c393443127@nixpkgs.nixlore.dev>
In-Reply-To: <41301@nixpkgs.nixlore.dev>
References: <41301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41301#issuecomment-393443127
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41301&attempt_id=5cd41304-60d6-4e5d-9ed1-2f8c2b92d358)

Attempted: cargo-edit

Partial log (click to expand)
```


failures:
    upgrade_prints_messages

test result: FAILED. 11 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out

error: test failed, to rerun pass '--test cargo-upgrade'
builder for '/nix/store/4l2zgrmjw7nh2x3ids7101n6qhld1b2w-cargo-edit-0.3.0-beta.1.drv' failed with exit code 101
error: build of '/nix/store/4l2zgrmjw7nh2x3ids7101n6qhld1b2w-cargo-edit-0.3.0-beta.1.drv' failed
```

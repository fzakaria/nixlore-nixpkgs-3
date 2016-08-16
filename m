From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] go: add version 1.7 [WIP]
Date: Tue, 16 Aug 2016 23:48:03 +0000
Message-ID: <17786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17786
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO: figure out if godoc will end up in the right place

Currently stuck on

```
misc/cgo/testcarchive
--- FAIL: TestExtar (1.42s)
    carchive_test.go:478: # libgo4
        /nix/store/6gkzwcp486ay95m4am846kpcj2vj05l3-go-1.7/share/go/pkg/tool/linux_amd64/link: running /nix/store/6gkzwcp486ay95m4am846kpcj2vj05l3-go-1.7/share/go/misc/cgo/testcarchive/testar failed: fork/exec /nix/store/6gkzwcp486ay95m4am846kpcj2vj05l3-go-1.7/share/go/misc/cgo/testcarchive/testar: no such file or directory

    carchive_test.go:479: exit status 2
```

going to work on this more tomorrow, bedtime rn

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17786
base-commit: 5a501bd828b19e9cef4589b3b9dc2852401a2882

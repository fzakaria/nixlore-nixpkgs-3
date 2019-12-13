From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix run crashes
Date: Fri, 13 Dec 2019 10:32:20 +0000
Message-ID: <75597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75597
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix run nixpkgs.nix-info -c nix-info -m
nix: src/libexpr/attr-set.hh:54: void nix::Bindings::push_back(const nix::Attr&): Assertion `size_ < capacity_' failed.
Aborted (Speicherabzug geschrieben)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75597

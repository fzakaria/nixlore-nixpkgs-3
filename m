From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `dust` errors with `which: no rlwrap` on PATH
Date: Sun, 27 Oct 2019 23:59:20 +0000
Message-ID: <72129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72129
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `dust` reports:
```
which: no rlwrap in <path>: line 29: /nix/store/s3s2algxdazksmakbsrln394m9ahk5m8-pixie-0-r1364-jit/bin/pixie-vm:
```
**To Reproduce**

1. Install `dust` on NixOS 19.09.
1. Invoke `dust`.

**Metadata**
I ran `nix run nixpkgs.nix-info -c nix-info -m` but got `error: attribute 'nixpkgs' in selection path 'nixpkgs.nix-info' not found`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72129

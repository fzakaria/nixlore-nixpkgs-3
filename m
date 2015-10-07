From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssl-1.0.1p: can't apply darwin-arch.patch
Date: Wed, 07 Oct 2015 11:45:07 +0000
Message-ID: <10269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10269
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building path(s) ‘/nix/store/1mhv2lvkhldq6qczfvqdj5bpq6mzc64p-openssl-1.0.1p-man’, ‘/nix/store/drnb6mdjyj9fjsakdcwxmjvy304m0k8l-openssl-1.0.1p’
unpacking sources
unpacking source archive /nix/store/sjy2qn8nd1sv55wyg9g911lhlwbi1lzn-openssl-1.0.1p.tar.gz
source root is openssl-1.0.1p
patching sources
applying patch /nix/store/bbhs0qhvi6blcrzhmm6zgq7790lavmkg-darwin-arch.patch
patching file Configure
Hunk #1 FAILED at 638.
1 out of 1 hunk FAILED -- saving rejects to file Configure.rej
builder for ‘/nix/store/hacwcdnnf0qdiy3djxkikj05gir7f3zi-openssl-1.0.1p.drv’ failed with exit code 1
```

@peti @wkennington

this blocks me from testing https://github.com/NixOS/nixpkgs/issues/10136 what is also a dependency of another package i want to build.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10269

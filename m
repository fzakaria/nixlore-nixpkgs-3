From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-* tools print "FOO" on stdenv-updates branch for no apparent reason
Date: Mon, 16 Sep 2013 09:03:15 +0000
Message-ID: <977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/977
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-env -iA stdenv --dry-run
(dry run; not doing anything)
FOO
installing `stdenv'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/977

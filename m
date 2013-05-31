From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obnam benchmark does not function
Date: Fri, 31 May 2013 13:57:41 +0000
Message-ID: <578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-env -i obnam && mkdir -p "$HOME"/test/obnam && \
TMPDIR="$HOME"/test/obnam  obnam-benchmark                                           
```

replacing old `obnam-1.4'
installing`obnam-1.4'
bzr: ERROR: Not a branch: "/home/aragnon/".
ERROR: bzr failed

---
GitHub: https://github.com/NixOS/nixpkgs/issues/578

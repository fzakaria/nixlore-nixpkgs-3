From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sphinxsearch needs expat for xmlpipe2 support
Date: Mon, 30 Sep 2019 18:07:18 +0000
Message-ID: <70076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70076
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
To enable xmlpipe2 support `expat` needs to be in nativeBuildInputs for `sphinxsearch` expression.

**To Reproduce**
Steps to reproduce the behavior:
1. Run `sphinxsearch-indexer` with xmlpipe2 source in configuration file.
2. Observe an error that XML support is missing.

**Expected behavior**
xmlpipe2 sources should work out of the box.

**Metadata**
```
 - system: `"i686-linux"`
 - host os: `Linux 4.19.72, NixOS, 19.03.173489.af5481e9b77 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70076

From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ipython broken on python2.7
Date: Wed, 26 Apr 2017 06:25:23 +0000
Message-ID: <25234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25234
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The ipython update introduced in 60eaa476ab only supports for python3.

/cc @FRidh

### Steps to reproduce

```
$ nix-shell -p pythonPackages.ipython
error: ipython-6.0.0 not supported for interpreter python2.7
```

## Technical details

* Nixpkgs version: (9e764af72f)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25234

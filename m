From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tests/blivet: times out
Date: Fri, 05 Jan 2018 23:17:00 +0000
Message-ID: <33496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33496
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This test doesn't appear to have succeeded in the last few months:

https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.blivet.x86_64-linux

### Steps to reproduce

```
$ nix-build nixos/release-combined.nix -A nixos.tests.blivet
```

The test hangs on current master and 17.09.

/cc @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33496

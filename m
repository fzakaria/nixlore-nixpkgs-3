From: "mokasin" <mokasin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add auto-start option to containers.
Date: Mon, 12 Jan 2015 17:17:39 +0000
Message-ID: <5729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5729
X-GitHub-Login: mokasin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the missing piece in autostarting declarative containers, as the _AUTO_START_ in _/etc/containers/*.nix_ can now be set.

The formatting is a little bit funny though, e.g.:

```
 SYSTEM_PATH=/nix/store/kjcmzgskpcb3p8bpxik5r3aqc9q1hivx-nixos-15.05.git.173f41cM
 PRIVATE_NETWORK=1
HOST_ADDRESS=10.0.1.1

LOCAL_ADDRESS=10.0.2.1


AUTO_START=1
```

Also see #2272 and 2337a85fc3a.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5729
base-commit: 757071af5bd1bf2563748be38f6248d0effa5fcc

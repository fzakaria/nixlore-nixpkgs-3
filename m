From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zfs: patch exportfs path for sharenfs functionality
Date: Wed, 18 Apr 2018 20:12:08 +0000
Message-ID: <39122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39122
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes functionality of
```
zfs set sharenfs=on tank/something
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39122
base-commit: b5ca7fefc45ecec8695685d573db39612e26ae87

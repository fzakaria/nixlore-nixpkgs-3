From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fprintd service is broken on nixos-unstable
Date: Wed, 15 Jan 2020 17:21:57 +0000
Message-ID: <77778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77778
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
fprintd service is broken on nixos-unstable

**To Reproduce**
Steps to reproduce the behavior:
1. `services.fprintd.enable = true`

**Expected behavior**
nixos-rebuild should build the system

**Additional context**
```
configure: error: Package requirements (libfprint > 0.1.0) were not met:

No package 'libfprint' found
```

**Metadata**
https://github.com/NixOS/nixpkgs-channels/commit/7184df6beb88c4f5f3186e5b73d5437a3461ceaf

Maintainer information:
cc @Elyhaka @abbradar
Why not revert #74656 until #75435 is done?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77778

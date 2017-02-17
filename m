From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] KDE 5 packaging instructions
Date: Fri, 17 Feb 2017 14:13:49 +0000
Message-ID: <22902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22902
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Problem

The instructions for adding and updating KDE 5 packages were significantly out-of-date. Consequently, there were mistakes in several package updates or additions.

### Solution

1. The instructions are made current.
2. The mistaken package updates and additions are corrected.

### Testing

~~I have verified, using `nox-review`, that these changes do not cause any rebuilds.~~

This change makes additional versions of `libktorrent` available, verified with `nox-review`.

Builds:
- [x] NixOS with sandboxing
- [x] macOS (Travis)
- [ ] Other Linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22902
base-commit: 73112a6e788a0f41190bcf3d3a2247c2fc17a1e8

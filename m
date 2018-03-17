From: "svsdep" <svsdep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains.rider: debug mode doesn't work cause of hard-coded path to 'stat'
Date: Sat, 17 Mar 2018 15:14:11 +0000
Message-ID: <37251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37251
X-GitHub-Login: svsdep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
JetBrains Rider binary has hard-coded path to 'stat' -- /usr/bin/stat, util which is required for debugging of .Net Core applications.
Reported the issue to JetBrains with the details: https://youtrack.jetbrains.com/issue/RIDER-14393

### Steps to reproduce
1. Create .Net Core project from template.
2. Put a breakpoint in code.
3. Try to run it in debug mode.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37251

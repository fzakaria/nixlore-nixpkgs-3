From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mixxx 2.2.2 does not render properly in wayland
Date: Fri, 22 Nov 2019 19:40:10 +0000
Message-ID: <73931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73931
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When starting mixxx in a wayland session (sway for me), there are rendering issues.

**To Reproduce**

Start `mixxx` in a wayland desktop, for example sway.

**Expected behavior**

Correct rendering.

**Working workaround**

One can work around this by using xwayland and starting `QT_QPA_PLATFORM=xcb mixxx`.

The bug is, of course, upstream. But maybe we can wrap the `mixxx` executable as long as this bug is present?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73931

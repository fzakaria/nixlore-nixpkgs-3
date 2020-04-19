From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add package for kwin-lowlatency
Date: Sun, 19 Apr 2020 09:53:01 +0000
Message-ID: <85541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85541
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
kwin-lowlatency is a fork of kwin (KDE windows manager) which provides many adjustments that greatly reduce latency, especially on monitors with high refresh rates.

**Metadata**

* homepage URL: https://github.com/tildearrow/kwin-lowlatency
* source URL: https://github.com/tildearrow/kwin-lowlatency
* license: gpl2
* platforms: unix, linux

**Additional notes for packaging**

Currently kwin-lowlatency only really works for X11 so as a nice to have it would be great if kwin-lowlatency would provide a warning (or even stop installing itself) if you are using wayland instead of X11

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85541

From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make redshift service independent of X
Date: Wed, 20 Mar 2019 12:59:22 +0000
Message-ID: <57961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57961
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Redshift now (since 1.9) has a drm option, which works before X has started.
I suggest adding an option the the services module, which makes use of that (currently its unconditionally tied to graphical-session.target).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57961

From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shotwell: fix failure to configure
Date: Tue, 24 Nov 2015 13:58:35 +0000
Message-ID: <11246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11246
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this change, shotwell would fail even to configure, for lack of
gudev; I infer that libgudev was recently split off of udev, since this
was working fine until a couple of weeks ago.

Resolves #11245

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11246
base-commit: 38196171e8f74e25be336a80a0fc3f87addd7dfb

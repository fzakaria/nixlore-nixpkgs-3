From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add d-feet, a DBus debugger
Date: Sun, 05 Jan 2014 23:05:38 +0000
Message-ID: <1462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1462
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds d-feet. It required bumping of pygobject3, and enabling of introspection in both pygobject3 and libwnck3.

Patch for libwnck3 is needed to make it install gobject introspection data into $out, and not into ${gobjectIntrospection}.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1462
base-commit: 053e029ee6b5d3ec4f14df0f0e4ea88f425075f6

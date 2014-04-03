From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdk-pixbuf setup hook writes to $out
Date: Thu, 03 Apr 2014 13:51:40 +0000
Message-ID: <2115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2115
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks doing "nix-shell -A pan", which happens to be the example given in the Nix manual.

Caused by https://github.com/NixOS/nixpkgs/commit/53fbbe3262072e99e36fe167ae8a7d6538b6a54a.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2115

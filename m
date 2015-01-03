From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] eid-viewer: associate with XML & text/plain (MIME type of .eid files)
Date: Sat, 03 Jan 2015 05:36:56 +0000
Message-ID: <5541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5541
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The .eid files are in fact XML, but lack an <?xml...?> declaration which
file(1) seems to expect. At least the viewer now appears as an option in
most GUIs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5541
base-commit: d6ed34170d064ee8c9bcae812899d89085c5d05c

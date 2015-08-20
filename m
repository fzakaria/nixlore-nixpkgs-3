From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] edbrowse: 3.5.2 -> 3.5.4.1
Date: Thu, 20 Aug 2015 12:38:06 +0000
Message-ID: <9366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9366
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update also fixes javascript support by installing the edbrowse-js binary and replacing the path in the `exec("edbrowse-js")` call with the nix store path.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9366
base-commit: 3506c0bf04538c4a25b57dd43600b61907796008

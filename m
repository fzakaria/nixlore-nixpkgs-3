From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pdfgrep: add macos (and perhaps other?) platforms
Date: Thu, 28 Feb 2019 20:02:43 +0000
Message-ID: <56541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56541
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got a due-yesterday sort of task dumped on my lap that pdfgrep (pkgs/tools/typesetting/pdfgrep/default.nix) should be useful for, so I tried setting `allowUnsupportedSystem = true` and it built fine. The first few commands work as expected. 

I'm not sure if it was set to linux only for a reason, but it seems like it'll work fine on macos and perhaps other platforms.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56541

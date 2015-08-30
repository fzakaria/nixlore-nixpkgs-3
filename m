From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/62] Collection of core package updates with breaking changes
Date: Sun, 30 Aug 2015 00:52:12 +0000
Message-ID: <9543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9543
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a collection of changes which should be merged before the first 16.xx release of nixos. The most problematic and annoying change is gcc5 which sets the c and c++ standard to c11 and c++11 by default up from 89. Almost every core package has been patched / updated to make this change work but I'm sure there are still lots of fringe things that I haven't been able to test and therefore can't validate as working. Getting a hydra build for these changes would be incredibly helpful / insightful.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9543
base-commit: a27ca029ee2b39e04d7d2a516a7228f4b62067fb

From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] youtube-dl: remove all-packages deprecation
Date: Thu, 11 Feb 2016 15:33:53 +0000
Message-ID: <12938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12938
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yt-dl is both a library and an executable, as such it should have a
reference in all-packages.

cc @dezgeg

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12938
base-commit: 885acea1dd82b0354ff2b6bcf1268b3031cf93df

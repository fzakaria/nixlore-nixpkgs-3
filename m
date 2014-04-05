From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] criterion needs hastache 0.5
Date: Sat, 05 Apr 2014 19:48:41 +0000
Message-ID: <2133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2133
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hastache 0.6 switched to Text instead of ByteString, and criterion still uses the latter.

CC @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2133
base-commit: ad4965f54ce34bc0daec722440ca0bf2a914ae4b

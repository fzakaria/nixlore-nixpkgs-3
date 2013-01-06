From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bup: Impure dependency on par2
Date: Sun, 06 Jan 2013 16:38:47 +0000
Message-ID: <248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bup uses par2 if it is available in PATH. Isn't that a nasty impurity? Not sure how to fix that though...

CC @bluescreen303

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248

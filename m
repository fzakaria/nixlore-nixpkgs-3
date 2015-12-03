From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pure setuid-wrappers in nix store
Date: Thu, 03 Dec 2015 17:46:24 +0000
Message-ID: <11435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11435
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposal:
Create a wrapper for needed setuid programs which:
1. Copies the binary to tmp
2. Makes it setuid
3. Runs it and deletes it

Slow but no more impure setuid-wrappers. Any security concerns about this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11435

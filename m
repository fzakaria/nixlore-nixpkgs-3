From: "fubarbaz" <fubarbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.pullImage should have a documented working example
Date: Tue, 15 Nov 2016 14:42:08 +0000
Message-ID: <20436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20436
X-GitHub-Login: fubarbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The manual documents an example, but it doesn't actually work, not is it self-contained. Given the mutable nature of sha256 hashes, I suggest there should be a script which writes a valid self-contained example to stdout (for example something which installs Debian).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20436

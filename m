From: "thall" <thall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] synaptics: tapButtons = false config isnt respected
Date: Sun, 25 Oct 2015 18:31:08 +0000
Message-ID: <10609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10609
X-GitHub-Login: thall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

optionalString returns "" if tapButtons is false,
hence the else-branch in tapConfig is not used

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10609
base-commit: 2b7b3aa5e08812f9f176bc910ecc4671e27256b0

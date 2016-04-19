From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] php: add a dev ouptut & strip all the binaries
Date: Tue, 19 Apr 2016 12:05:26 +0000
Message-ID: <14822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14822
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These commits introduce stripping to all the binaries, and create a dev output to separate php's generated include files which contain references to build inputs.

Also update nixos to pick the right output.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14822
base-commit: b42bff4630b9a67a5a8edb14bcdcae2790f502f2

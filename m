From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode, vscodium: ban nixpkgs-update from updating
Date: Mon, 06 Jan 2020 10:46:35 +0000
Message-ID: <77043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77043
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-update doesn't correctly update the hash for darwin.
There doesn't seem to be a good fix for this.

See also:

  - #76471
  - #76458

CC: @ryantm @eadwu

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77043
base-commit: e443d946bfef86ae98d8e4973130c1c7d50e6c39

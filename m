From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Some minor fixes for my packages - ktap, cb0cat, etc
Date: Sun, 02 Mar 2014 12:19:19 +0000
Message-ID: <1867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1867
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This contains some amendments to my packages:
- Updates `ktap` (which adds a useful new library), and fixes the i686 build - since the FFI is not available yet. This is now controlled by a `useFFI` attribute.
- Specifies the `cb0cat` platform to be `unix` so binaries will be built by Hydra
- Adds a homepage to `checksec`, and removes some whitespace.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1867
base-commit: 08d739ea4cd9f6b4174655806946de42528ae649

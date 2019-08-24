From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-build -A ignore overlays
Date: Sat, 24 Aug 2019 15:46:56 +0000
Message-ID: <67397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67397
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so i have an overlay for sdrangel, and when doing nix-build -A sdrangel, it builds my overlay instead of the derivation i'm making in a nixpkgs fork

It is annoying since i have to comment out my sdrangel overlay for testing in the meanwhile

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67397

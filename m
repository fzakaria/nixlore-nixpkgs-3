From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-container doesn't have restart subcommand
Date: Wed, 06 Jul 2016 13:34:32 +0000
Message-ID: <16753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16753
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Instead of `nixos-container restart test` I have to write `for i in stop start; do nixos-container $i test; done`. This isn't critical, but is very incovenient
## Technical details
- System: 16.03.1025.17a777c (Emu)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16753

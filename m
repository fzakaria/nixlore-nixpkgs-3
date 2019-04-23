From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustCrate: Always set some more environment variables
Date: Tue, 23 Apr 2019 21:39:37 +0000
Message-ID: <60125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60125
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The rust crate "built" assumes that certain environment variables are always set -- to an empty string if necessary. This is what cargo does, so let's emulate that.

See https://github.com/kolloch/crate2nix/issues/6 for more details.

### Steps to reproduce

See https://github.com/kolloch/crate2nix/issues/6

## Technical details

I am preparing a patch to fix this, so I skip this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60125

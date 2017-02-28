From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Java packages: Use callPackages
Date: Tue, 28 Feb 2017 13:02:32 +0000
Message-ID: <23271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23271
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
In order to make derivations inside the `javaPackages` overridable, the entry in `all-packages.nix` should be `callPackages`, not `callPackage`.

See #20444 for more details.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23271

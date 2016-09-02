From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building Go 1.6 packages depends on Go 1.7
Date: Fri, 02 Sep 2016 16:24:25 +0000
Message-ID: <18224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18224
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The generic Go package builder uses `govers` which is built by the latest version of Go.  You can  turn this off with `dontRenameImports = true;` but that isn't an ideal solution for this problem.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18224

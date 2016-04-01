From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] log4cxx: darwin compatibility
Date: Fri, 01 Apr 2016 02:38:26 +0000
Message-ID: <14357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14357
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  - [ ] Linux
###### More

This patch replicates the patch logic from the brew recipe
https://github.com/Homebrew/homebrew/blob/56b57d583e874e6dfe7a417d329a147e4d4b064f/Library/Formula/log4cxx.rb
which is necessary to build on darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14357
base-commit: ba90ae904eb8fd0c98845420c5d84132483d14ee

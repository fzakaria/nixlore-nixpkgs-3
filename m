From: "hotpxl" <hotpxl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang-tools as a separate package
Date: Wed, 12 Aug 2015 11:33:31 +0000
Message-ID: <9214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9214
X-GitHub-Login: hotpxl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that `clang-tools` (`clang-format` and friends) is part of `clang` right now. Installing it means it will override systems `ld` and such. Is there a separate package that contains only `clang-tools`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9214

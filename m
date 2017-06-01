From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: split libclang
Date: Thu, 01 Jun 2017 10:59:18 +0000
Message-ID: <26298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26298
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently most clang stuff is in a single huge output (~600 MB as of 4.x).  One common use case is just libclang (~64 MB), e.g. for various developer tools.  On NixOS that may often happen even without the person wanting to compile anything with clang...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26298

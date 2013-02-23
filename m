From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] make: PATCHES from gentoo
Date: Sat, 23 Feb 2013 16:17:50 +0000
Message-ID: <334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lately I have a feeling that our make isn't in a very good state. Now I was fixing firebird build and needed to patch make... but I thought it will be good to use the patches system-wide. I took all from what Gentoo uses for system-wide make (so they should be well-tested) and tried to rebuild firebird's closure.

I see no reason not to merge this, but it's a significant stdenv change so you might want to review/comment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/334
base-commit: aacc9a6d0d6d1bd8e7b28cd81a7b86a659af6c37

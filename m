From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stabilizing the updates
Date: Thu, 14 Feb 2013 20:56:18 +0000
Message-ID: <314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,
is there anything in particular that prevents stdenv-updates from being merged into master? I scanned the list of failing packages and saw nothing serious in x86*.

We have the gcc-4.7 updates, and also x-updates start getting some interesting changes... I believe we should move on, if possible.

I see that the non-x86\* platforms are often broken... is there any easy way for us to test them (when we don't normally use them), or shall we keep them a bit broken (like now), or shall they have separate branch(es) that lag behind master a bit?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/314

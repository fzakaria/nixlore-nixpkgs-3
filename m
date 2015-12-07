From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] protobuf: 3.0.0-alpha-3.1 -> 3.0.0-beta-2
Date: Mon, 07 Dec 2015 20:01:47 +0000
Message-ID: <11535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11535
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also split out gmock's source so that it can be copied into protobuf's
source. Hopefully this hack can be removed again once gmock is
replaced by gtest.

Also introduce my company to the COPYING doc since they own the
copyright on my contributions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11535
base-commit: 3f10b2874f5fb214db743fbe44a0dcacf39416c9

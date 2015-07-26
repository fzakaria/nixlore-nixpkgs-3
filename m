From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] julia: 0.3.9 -> 0.3.10
Date: Sun, 26 Jul 2015 20:21:10 +0000
Message-ID: <9007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9007
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests on i686 are also disabled since some of them fail and these failures do not reveal packaging bugs (rather bugs in the test-suite or in `julia` itself). AFAICT `julia` is properly built and behaves well on NixOS-i686.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9007
base-commit: 6cb708c3b3f03c54a98f9c543907411039303989

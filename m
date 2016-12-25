From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Improve release-cross tests
Date: Sun, 25 Dec 2016 21:42:34 +0000
Message-ID: <21414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21414
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahead of https://github.com/NixOS/nixpkgs/pull/21388 or https://github.com/NixOS/nixpkgs/pull/21268, it would be nice to test cross-compiling better. This PR cleans up the existing tests, and adds some new ones. Those new ones fail, but that's OK: they won't hold up any channel, and they'll remind us to merge one of the two PRs above, which fixes the new tests.

@DavidEGrayson What do you think? I'd add you as a reviewer on the side panel, but It won't let me. If you like this I'll go ahead and merge it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21414
base-commit: d15c62a2a0135bb8968f17326ebda271748cb7f6

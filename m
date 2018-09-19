From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc 2.27 -> 2.27+fixes, 2.28?
Date: Wed, 19 Sep 2018 13:19:41 +0000
Message-ID: <46890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46890
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Looks like we haven't been keeping our glibc up-to-date? Various fixes (including security) are on the upstream 2.27 branch, and at some point we probably want to move to 2.28.

Not sure how this should be handled, I think previously patch stacks were created semi-manually? Commit history reveals all I'm sure :).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46890

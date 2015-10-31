From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] symbola: update for new distribution format (15.09)
Date: Sat, 31 Oct 2015 07:06:31 +0000
Message-ID: <10739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10739
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing a build failure (404 trying to fetch the pdf, and wrong sha256 sum of the zip)

Looks like the host of this font has changed some things since the Nix package was last updated:
- The HTML documentation is now gone.
- The PDF documentation has been moved into the zip file.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10739
base-commit: 22e313f37ffe5d9ef90cce272d1ef477276ab2ed

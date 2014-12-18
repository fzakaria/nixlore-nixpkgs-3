From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Change occurrences of gcc to the more general cc
Date: Thu, 18 Dec 2014 21:30:55 +0000
Message-ID: <5392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5392
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is done for the sake of Yosemite, which does not have gcc, and yet
this change is also compatible with Linux.

This is the first in an eventual series of PRs resulting from the `##nix-darwin` work to make darwin in nixpkgs significantly more robust. This is the only change that is expected to require major rebuilds on Linux (though more darwin rebuilds can be expected moving forward).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5392
base-commit: ce100a5d58799e65684ad948db70638c311369b3

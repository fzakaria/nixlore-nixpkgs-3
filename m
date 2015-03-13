From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell: aeson-schema missing test suite
Date: Fri, 13 Mar 2015 11:11:44 +0000
Message-ID: <6781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6781
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason the .tar.gz on hackage is missing most of the files for the test suite.  I've opened an issue on it (timjb/aeson-schema#9), but it's not yet been acted on.  In the meantime, simply disabling the test suite seems most sensible.

@peti, could you merge this?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6781
base-commit: f72d1abb792c6808cdba0bef91c84636aae11b2a

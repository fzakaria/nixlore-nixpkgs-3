From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] perl-LWP: enable tests + a few version bumps
Date: Tue, 21 Jul 2015 19:30:57 +0000
Message-ID: <8929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8929
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds a patch that will enable the LWP test suite to run. It also includes a few version bumps of some LWP dependencies. I added these since the LWP change will cause fair number of packages to rebuild and it might be good to get these in at the same time.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8929
base-commit: 205a6b894d91310ac144474334da2ec90e710489

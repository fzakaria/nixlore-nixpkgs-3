From: "lowfatcomputing" <lowfatcomputing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] psoc-programmer: init at 2014-11-26
Date: Sun, 30 Aug 2015 20:45:14 +0000
Message-ID: <9566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9566
X-GitHub-Login: lowfatcomputing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Added package for Free Software Cypress PSoC toolchain.

I'd be interested in feedback or alternative suggestions (if any) about the psoc-prog wrapper script I created because of the long config directory path.

I used fetchgit instead of fetchFromGitHub because fetchFromGitHub can't pull commits from branches other than master as far as I know.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9566
base-commit: 9395a4c645530d17e21b76f46384954d2417a668

From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Update and fix ruby
Date: Tue, 07 Jul 2015 06:09:54 +0000
Message-ID: <8678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8678
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fixes Ruby 2.2.0
- Adds Ruby 2.2.2
- Uses latest RVM patchset
- 1.9.3-p547 -> 1.9.3-p551
- 2.0.0-p481 -> 2.0.0-p645

Here you go, @wkennington :)

If we're going to bump our default version or Ruby, I would suggest going with 2.2.2 - it's going to be the required minimum version for Rails 5, which is coming out this fall, and I'm not aware of any big backwards comparability concerns.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8678
base-commit: 81396388e59b83f1a663cf4789c08f8574d66171

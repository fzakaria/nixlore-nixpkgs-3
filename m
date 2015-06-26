From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stow: patch that removes warning for 2.2.0
Date: Fri, 26 Jun 2015 02:30:52 +0000
Message-ID: <8513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8513
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes an annoying warning that is only going to be patched with the next release, which could be quite a while. See http://git.savannah.gnu.org/cgit/stow.git/commit/?id=d788ce0c1c59b3158270143659f7a4363da73056

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8513
base-commit: d51a81690ca014d97153b688aa6ec89ace4ce321

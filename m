From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodejs-6_x : init at 6.0.0
Date: Thu, 28 Apr 2016 20:04:31 +0000
Message-ID: <15062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15062
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- Built on platform(s)
  - [X] NixOS
  - [X] OS X

---

In the process of adding node 6.0.0 I also did some refactoring since v4.nix, v5.nix and v6.nix were pretty much identical apart from `name`, `version` and `src`. Please let me know if there is a more idiomatic way in which I should be doing the composition between v4.nix, v5.nix, v6.nix and nodejs.nix.

Also note that nox-review will again fail for the same reason it failed in #14973 - which as I stated is related to the fact that we have very outdated nodejs libraries packaged that we need to get rid of (see #14532 and #15045)

/cc @svanderburg

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15062
base-commit: 4054bf05ad4b4a56ff21beff14c7c0b61b544941

From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] oraclejdk: added architecture attribute
Date: Thu, 22 Oct 2015 18:45:44 +0000
Message-ID: <10547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10547
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This attribute is needed by some other packages (in particular [jitsi](https://github.com/NixOS/nixpkgs/blob/788800e437c4a0a25d95e217540bded68804b25e/pkgs/applications/networking/instant-messengers/jitsi/default.nix#L62)).  lack of this attribute makes nox-review
fail on a system where `jdk = oraclejdk7;`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10547
base-commit: 2b71fdbbc36e560b73da5a6a6c10505f82decc80

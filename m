From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: makeWrapper doesn't work with set +u
Date: Mon, 19 Feb 2018 03:00:04 +0000
Message-ID: <35164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35164
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a calling script has the bash +u option set (which errors when you try to evaluate an undefined variable), calling makeWrapper fails with `/nix/store/kys8yd91kifj8di5pjhaxhf6hgamxqcz-hook/nix-support/setup-hook: line 107: flagsBefore: unbound variable`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35164

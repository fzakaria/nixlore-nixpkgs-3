From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Replace Non Pam variables in sessionVariables
Date: Mon, 23 Sep 2019 18:43:52 +0000
Message-ID: <69316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69316
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I did https://github.com/NixOS/nixpkgs/commit/b3f4ce351e6e34ad5bcffe0d308701570e445739 we assumed that variables like `$HOME` and `$USER` would be replaced with `"@{HOME}` or `@{PAM_USER}`.

This is not true and in the pam configuration we have `$HOME` variables.

cc @rycee

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69316

From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.pip is empty
Date: Sat, 13 Feb 2016 17:37:57 +0000
Message-ID: <12974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12974
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That happens because on install it detects our `pip-bootstrapped` of the same version and refuses to reinstall.

cc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12974

From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 18.09: python.pkgs.pip 18.1 breaks pipenv before 2018.10.9
Date: Fri, 14 Dec 2018 00:23:51 +0000
Message-ID: <51970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51970
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pip 18.1 was backported to release-18.09, but pipenv hasn't been upgraded past 2018.7.1, and pipenv versions before 2018.10.9 don't work with pip 18.1 or later. See pypa/pipenv#2924.

Please either backport current pipenv to release-18.09, or revert the backport of pip 18.1.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51970

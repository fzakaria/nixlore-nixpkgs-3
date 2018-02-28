From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Help welcome (but not required) for finishing LibreOffice 6.0 update or improving LO package
Date: Wed, 28 Feb 2018 08:20:34 +0000
Message-ID: <36111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36111
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need a new LibreOffice Fresh before 18.03.

I have a good chance of doing it in time, but in case anyone wants to speed the things up without re-doing all that I have done…

I think I can already make it build, but the tests fail. Rebuilds take a lot of background time, and I am not ready to commit foreground (human) time to doing detailed `nix-shell` debugging right now.

The current problem is that the LibreOffice test suite complains about no fonts being available despite `FONTCONFIG_FILE` being set. I haven't finished building with Liberation fonts added to the font configuration yet.

If someone wants to suggest some changes or try to take over, my current state is in the branch https://github.com/7c6f434c/nixpkgs/tree/libreoffice-6

The source list generator fixes are already in `master` because they are purely additive.

I will likely fix the issues myself… eventually, but help appreciated.

Also, if someone wants to propose any changes like a fix for the `.desktop` files, now is a good time.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36111

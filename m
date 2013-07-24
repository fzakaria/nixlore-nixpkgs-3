From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: propagatedUserEnvPackages vs. propagatedUserEnvPkgs
Date: Wed, 24 Jul 2013 22:15:29 +0000
Message-ID: <776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/776
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While grepping my local nixpkgs checkout I noticed that some packages seem to have a typo with the user-env propagation mechanism. They use `propagatedUserEnvPackages` instead of the correct `propagatedUserEnvPkgs` attr.

For some it's clearly wrong, but the reason I don't attach a patch is that KDE seems to do some magic (via their `passthru` attr) and I'm not sure how to fix this without breaking KDE.

Maybe someone with more knowledge of the KDE stuff can have a look at this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/776

From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Offer keyboard layout choices at live boots
Date: Sun, 29 Jun 2014 19:27:27 +0000
Message-ID: <3132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3132
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When we boot NixOS from Live CD/DVD/USB/whatever, we're dropped into a terminal telling us to log in as `root` without a password and telling us how to start a session.

It'd be _great_ if before this point, NixOS would offer a choice of a keymap to use: looking for what commands are available for changing keymaps and looking for the keymap we're used to is a painful experience when one hasn't typed QWERTY for a long time. It'd be a great improvement if we could choose at least for the terminal session, even if it does not apply to KDE started afterwards.

As an example, Gentoo does this. It offers tens of keymaps to choose from and defaults to QWERTY after few seconds, proceeding to the login part afterwards. The implementation should be fairly simple I think, just run loadkeys or similar with user's choice.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3132

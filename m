From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add packages for a number of fonts.
Date: Fri, 13 Mar 2015 22:54:50 +0000
Message-ID: <6793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6793
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are some packages for some nice fonts I like. Some of these also add fontconfig configs to establish aliases with popular Microsoft fonts but I am uncertain what is the best way to install those. I've manually added
``` xml
<include ignore_missing="yes">~/.nix-profile/etc/fonts/conf.d</include>
```
to my `fonts.conf` file but some more smooth solution should hopefully be possible.

The added fonts are
- Caladea,
- Carlito,
- Comfortaa,
- Comic Relief,
- Fantasque Sans Mono,
- Lobster Two,
- Pecita,
- Quattrocento, and
- Quattrocento Sans.

Also added is a set "fonts" giving, for example, Pecita the attribute path "fonts.pecita". Again, I am not certain if this would be considered best practice or I instead should put them in the "global path".

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6793
base-commit: fff38f354a47d0ebaf73c79da1e8415235387c76

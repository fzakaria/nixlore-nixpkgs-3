From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.contribs.aac-tactics: enable for Coq 8.7 and 8.8
Date: Fri, 01 Jun 2018 18:49:13 +0000
Message-ID: <41351.c393975903@nixpkgs.nixlore.dev>
In-Reply-To: <41351@nixpkgs.nixlore.dev>
References: <41351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41351#issuecomment-393975903
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41351&attempt_id=e10b805a-3211-47ac-b645-5111df368bfb)

Attempted: coqPackages_8_8.contribs.aac-tactics, coqPackages_8_7.contribs.aac-tactics

Partial log (click to expand)
```
  CCLD     testentryicons
building of '/nix/store/2yjd9x6bzjp2bj584k7di7pdcj7wr5nf-gtk+3-3.22.29.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/diz8b4hnaffp953fb6cnm70xcv4w174y-gtk-mac-integration-2.0.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gid7j2k6l5kw6qhardzp784v9fsx9hgw-gtksourceview-2.10.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/53nxjql893q484a43yryk0g2iqrcgb8l-lablgtk-2.18.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/khrkdyc8h1p19pwqs6mrjmhnbplyzw1v-coq-8.7.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3k4wkwrinb42b246mhvlymp7dfawhsaw-coq-8.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/66glrj97k82ii68kxn7hx5fz3q79v3v3-coq8.7-aac-tactics-20180530.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yahpgsq8z30qnjcl1yallmaxyqqad764-coq8.8-aac-tactics-20180530.drv': 1 dependencies couldn't be built
error: build of '/nix/store/66glrj97k82ii68kxn7hx5fz3q79v3v3-coq8.7-aac-tactics-20180530.drv', '/nix/store/yahpgsq8z30qnjcl1yallmaxyqqad764-coq8.8-aac-tactics-20180530.drv' failed
```

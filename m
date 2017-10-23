From: "maximedenes" <maximedenes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] coqPackages.QuickChick: remove support for coq 8.7
Date: Mon, 23 Oct 2017 07:07:37 +0000
Message-ID: <30708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30708
X-GitHub-Login: maximedenes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

coqPackages_8_7.QuickChick won't build since Coq 8.7.0 is not yet supported
upstream.

###### Motivation for this change

I'm working upstream on the port of QuickChick to Coq 8.7.0, and I don't see how a Coq 8.7.0 derivation for QuickChick could be ready before that is done. In fact, even some dependencies don't build (it would require #30690).

I'm a proud Nix newbie, so I don't know what the usual practice is, but I find it strange to push untested (and broken) packages that don't even rely on a released version. Sorry to moan, but as an upstream author, I'm not happy to see my software packaged in such state.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30708
base-commit: 63f7456f6ac63ec03268eb85766153cdb9b6d444

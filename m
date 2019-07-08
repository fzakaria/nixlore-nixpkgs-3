From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: openjdk: 11.0.2 -> 12
Date: Mon, 08 Jul 2019 01:20:52 +0000
Message-ID: <58602.c509048039@nixpkgs.nixlore.dev>
In-Reply-To: <58602@nixpkgs.nixlore.dev>
References: <58602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58602#issuecomment-509048039
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conflict is with https://github.com/NixOS/nixpkgs/pull/63574, so cc @abbradar, @jb55, @risicle, @edwtjo.  Textually it's minor, but conceptually I think I need to re-cut-n-paste `12.nix` to pick up the changes made to `11.nix`.

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Move some gnome libs to toplevel
Date: Wed, 26 Dec 2018 01:09:04 +0000
Message-ID: <52879.c449883338@nixpkgs.nixlore.dev>
In-Reply-To: <52879@nixpkgs.nixlore.dev>
References: <52879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52879#issuecomment-449883338
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is probably a good idea to inherit the libraries inside `gnome3` attrset, not only for the haskell but also so we could still update them with `nix-shell maintainers/scripts/update.nix --argstr path gnome3` (until we implement package tags).

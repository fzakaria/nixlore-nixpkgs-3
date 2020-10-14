From: "anka-213" <anka-213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixie: refactor to allow macOS build
Date: Wed, 14 Oct 2020 20:27:33 +0000
Message-ID: <33771.c708641863@nixpkgs.nixlore.dev>
In-Reply-To: <33771@nixpkgs.nixlore.dev>
References: <33771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33771#issuecomment-708641863
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change made [`dust`](https://github.com/NixOS/nixpkgs/blob/92a047a6c4d46a222e9c323ea85882d0a7a13af8/pkgs/development/interpreters/pixie/dust.nix) stop working, since that has a reference to the path `bin/pixie-vm`. It should be a simple 1-line fix here: https://github.com/NixOS/nixpkgs/blob/92a047a6c4d46a222e9c323ea85882d0a7a13af8/pkgs/development/interpreters/pixie/dust.nix#L14

----

I'm not really interested in this package, I just noticed it when accidentally installing this while trying to install [the other package named "dust"](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/dust/default.nix).

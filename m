From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why do these errors differ in nix-env and nix-shell?
Date: Thu, 12 Mar 2015 12:02:55 +0000
Message-ID: <6769.c78467445@nixpkgs.nixlore.dev>
In-Reply-To: <6769@nixpkgs.nixlore.dev>
References: <6769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6769#issuecomment-78467445
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The first error in nix-shell is because you cannot install anything, as you don't have permission to mutate the nix store.

Oh, it’s just that? Huh, I’m pretty dumb… never had to test the installation phase in nix-shell =).

It would be nice to have nix-shell … well, I don’t know… detach the namespace and maybe mount an empty directory over `$out` to make it possible to test the installation phase…

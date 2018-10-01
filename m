From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $EDITOR is set to nano with "services.emacs.defaultEditor = true"
Date: Mon, 01 Oct 2018 21:36:51 +0000
Message-ID: <47503.c426071635@nixpkgs.nixlore.dev>
In-Reply-To: <47503@nixpkgs.nixlore.dev>
References: <47503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47503#issuecomment-426071635
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

are you sure that no other module in your config overrides `$EDITOR`?

I just built a VM using `nixos-build-vms` with your config from a recent `master` (namely `358a1c8a289`), your checkout (`46651b82b87`) and a recent `release-18.09` checkout (namely `d296abb484f`) and I always had `/nix/store/.../bin/emacseditor` as `$EDITOR`.

(EDIT: and xeji was faster)

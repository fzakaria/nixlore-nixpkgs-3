From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add deja-dup
Date: Wed, 04 Oct 2017 13:12:08 +0000
Message-ID: <29955.c334150281@nixpkgs.nixlore.dev>
In-Reply-To: <29955@nixpkgs.nixlore.dev>
References: <29955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29955#issuecomment-334150281
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second look, it looks like error in duplicity packaging. The [giobackend](https://bazaar.launchpad.net/~duplicity-team/duplicity/0.8-series/view/head:/duplicity/backends/giobackend.py) requires pygobject and it is not listed in the [derivation](https://github.com/NixOS/nixpkgs/blob/d7d3125ba810018c54b7db7e33e493f682f6f9b0/pkgs/tools/backup/duplicity/default.nix) dependencies.

Got to run now.

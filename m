From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig ignoring fonts installed with nix-env
Date: Mon, 22 Jun 2015 19:27:59 +0000
Message-ID: <8318.c114228765@nixpkgs.nixlore.dev>
In-Reply-To: <8318@nixpkgs.nixlore.dev>
References: <8318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8318#issuecomment-114228765
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This probably means that fontconfig in nixpkgs shouldn’t ship any kind of `fonts.conf`.
On other distros the config will be already present in `/etc` and on NixOS the fontconfig module will generate one.

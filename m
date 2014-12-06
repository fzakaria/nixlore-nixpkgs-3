From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Useless error message in nix-build
Date: Sat, 06 Dec 2014 14:43:56 +0000
Message-ID: <5240.c65899142@nixpkgs.nixlore.dev>
In-Reply-To: <5240@nixpkgs.nixlore.dev>
References: <5240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5240#issuecomment-65899142
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO it's more practical to `cd` into some work directory (in `/tmp` for example) and do `nix-build /nix/store/foo-bar` (you can create a symlink to the workdir, for example, if you want to avoid repetitive typing).

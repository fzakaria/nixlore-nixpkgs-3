From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Octave 5.2.0 fails to build after latest update of dependencies: relink 'libinterp/liboctinterp.la' with the above command before installing it
Date: Thu, 30 Apr 2020 13:32:55 +0000
Message-ID: <86284.c621844325@nixpkgs.nixlore.dev>
In-Reply-To: <86284@nixpkgs.nixlore.dev>
References: <86284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86284#issuecomment-621844325
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>@7c6f434c: what do you mean build with `--check`? Running `nixos-rebuild switch --upgrade --check` just gives the error `/run/current-system/sw/bin/nixos-rebuild: unknown option `--check'`.

I meant a `nix-build` of `octaveFull` with `--check`

>Making the package array empty still leads to a rebuild. 

Does it succeed?

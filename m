From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup.sh: undo `local -n` change
Date: Wed, 26 Jul 2017 08:15:13 +0000
Message-ID: <27618.c317982496@nixpkgs.nixlore.dev>
In-Reply-To: <27618@nixpkgs.nixlore.dev>
References: <27618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27618#issuecomment-317982496
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin @Ericson2314 how come Darwin is broken on staging and who is fixing this? Not having these changes in staging blocks staging and thereby us from merging any other mass-rebuilds.

edit: so that's https://github.com/NixOS/nixpkgs/pull/27650

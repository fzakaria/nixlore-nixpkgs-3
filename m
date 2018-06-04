From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How are you supposed to use fetchpatch?
Date: Mon, 04 Jun 2018 19:24:42 +0000
Message-ID: <41401.c394469335@nixpkgs.nixlore.dev>
In-Reply-To: <41401@nixpkgs.nixlore.dev>
References: <41401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41401#issuecomment-394469335
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that @qolii got it right: he meant that Nix will search for the patches in the /nix/store under the same names in either case, and will not validate the found patch against the `sha256` hash of its contents.

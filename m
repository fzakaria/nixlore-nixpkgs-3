From: "kindaro" <kindaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zlib headers are not linked in ~/.nix-profile/include.
Date: Fri, 27 Jul 2018 09:38:55 +0000
Message-ID: <44144.c408367758@nixpkgs.nixlore.dev>
In-Reply-To: <44144@nixpkgs.nixlore.dev>
References: <44144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44144#issuecomment-408367758
X-GitHub-Login: kindaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto There must be a misunderstanding. I am not defining a package or derivation myself. What I am doing is manually building stuff using `cabal` that happens to be installed via Nix. So I do not think your advices are applicable.

By the way, when I say `nix-env --query --available '.*zlib.*'`, nothing similar to `zlib.dev` would appear.

Is there a particular reason to refrain from symlinking those files?

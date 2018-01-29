From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell cannot find installed dictionaries when using nix-shell
Date: Mon, 29 Jan 2018 17:23:36 +0000
Message-ID: <34308.c361319749@nixpkgs.nixlore.dev>
In-Reply-To: <34308@nixpkgs.nixlore.dev>
References: <34308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34308#issuecomment-361319749
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be a large change to the functionality of `nix-shell` and/or `nix run`. Creating that directory could be done with `buildEnv`. However, merging parts into a new derivation is typically not enough as wrappers may need to be updated as well. Anyway, it's out of scope of this issue.

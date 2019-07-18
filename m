From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cachix breaks `nix-env -qaP` (missing override attribute)
Date: Thu, 18 Jul 2019 13:27:26 +0000
Message-ID: <65007.c512815232@nixpkgs.nixlore.dev>
In-Reply-To: <65007@nixpkgs.nixlore.dev>
References: <65007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65007#issuecomment-512815232
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that's it then. See the comment I linked. That's why ofBorg did not detect it, because it was actually in Nixpkgs, though probably the way the set can be overridden needs to be improved.

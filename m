From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-shell" requires "bash" runtime dependency
Date: Sat, 29 Aug 2015 13:27:37 +0000
Message-ID: <9393.c135986712@nixpkgs.nixlore.dev>
In-Reply-To: <9393@nixpkgs.nixlore.dev>
References: <9393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9393#issuecomment-135986712
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that, if you need bash and its not a dependency, you need to explicitly add bash yourself.
`nix-shell '<nixpkgs>' -A hello -p bash`

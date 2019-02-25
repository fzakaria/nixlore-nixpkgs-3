From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.djinn fails to build
Date: Mon, 25 Feb 2019 17:35:33 +0000
Message-ID: <56024.c467103992@nixpkgs.nixlore.dev>
In-Reply-To: <56024@nixpkgs.nixlore.dev>
References: <56024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56024#issuecomment-467103992
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xaverdh I just tried to include `haskell.ghc822` in my environment.systemPackages and the build error says `attibute 'ghc822' is missing`. I also checked the `nix search` for a similar name and did not find it there either.

I guess the only way to include another ghc version would be to include the unstable channel.

From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prefix haskell package name with "haskell-"
Date: Sat, 26 May 2018 22:05:28 +0000
Message-ID: <41029.c392290970@nixpkgs.nixlore.dev>
In-Reply-To: <41029@nixpkgs.nixlore.dev>
References: <41029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41029#issuecomment-392290970
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AMDmi3 I have a solution: we can update the nix.py parser to look for keys starting with `haskellPackages` and immediately prefix "haskell:" to the package name. I'm working on this currently

From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "haskellPackages.extend" and "haskellPackages.override" are incompatible
Date: Sat, 09 Mar 2019 20:42:36 +0000
Message-ID: <26561.c471220218@nixpkgs.nixlore.dev>
In-Reply-To: <26561@nixpkgs.nixlore.dev>
References: <26561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26561#issuecomment-471220218
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DanBurton Here is what I'm using, based on @ElvishJerricco's [suggestion earlier in the thread](
https://github.com/NixOS/nixpkgs/issues/26561#issuecomment-354862897):

https://github.com/dhess/dhess-lib-nix/blob/f3f9660c4d86eabee40fd587b15c3535936857a3/overlays/haskell/lib.nix#L11

The syntax of `properExtend` is exactly the same as `extend`; e.g.:

https://github.com/dhess/dhess-nix/blob/8d2b3a1e840cc906224284f463ed990d8c13f07d/overlays/haskell-packages.nix#L18

Using this function has fixed a few problems I was having with `extend`.

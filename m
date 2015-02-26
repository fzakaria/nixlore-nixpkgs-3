From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] new package: hatt
Date: Thu, 26 Feb 2015 10:32:41 +0000
Message-ID: <6569.c76155662@nixpkgs.nixlore.dev>
In-Reply-To: <6569@nixpkgs.nixlore.dev>
References: <6569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6569#issuecomment-76155662
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis-CI produces false-positives like crazy. Personally, I completely ignore those builds.

Anyway, do you realize that `hatt` is available in Nixpkgs already?
```
$ nix-build "<nixpkgs>" -A haskell-ng.packages.ghc784.hatt
/nix/store/h9bfc36blbdng6w0h8dhyi4rpsws8lai-haskell-hatt-1.5.0.3
```

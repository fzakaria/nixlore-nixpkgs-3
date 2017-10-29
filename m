From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: nix-shell and nix-build yield different libraries using the same default.nix
Date: Sun, 29 Oct 2017 14:20:07 +0000
Message-ID: <30757.c340265812@nixpkgs.nixlore.dev>
In-Reply-To: <30757@nixpkgs.nixlore.dev>
References: <30757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30757#issuecomment-340265812
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizzup turn of the sandbox and see what happens
```
nix-build --option build-use-sandbox false
```

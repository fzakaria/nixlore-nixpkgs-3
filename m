From: "plumps" <plumps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: odfpy build broken
Date: Sat, 03 Feb 2018 14:38:58 +0000
Message-ID: <33362.c362815330@nixpkgs.nixlore.dev>
In-Reply-To: <33362@nixpkgs.nixlore.dev>
References: <33362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33362#issuecomment-362815330
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah okay,

because 
```nix-build https://github.com/NixOS/nixpkgs/archive/c1d9aff56e0ae52ee4705440fe09291a51e91977.tar.gz -A python2.pkgs.odfpy```
leads to the very same build issue

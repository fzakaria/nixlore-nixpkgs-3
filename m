From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.car is broken due to missing dependency
Date: Thu, 13 Oct 2016 20:19:54 +0000
Message-ID: <19527.c253627171@nixpkgs.nixlore.dev>
In-Reply-To: <19527@nixpkgs.nixlore.dev>
References: <19527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19527#issuecomment-253627171
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And indeed:
```
 > nix-env -f '<nixpkgs>' -iA rPackages.pbkrtest
error: attribute ‘pbkrtest’ in selection path ‘rPackages.pbkrtest’ not found
```

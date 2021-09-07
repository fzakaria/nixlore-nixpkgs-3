From: "ulysses4ever" <ulysses4ever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: matplotlib fails to install for python27 due to collision
Date: Tue, 07 Sep 2021 15:04:22 +0000
Message-ID: <36368.c914387574@nixpkgs.nixlore.dev>
In-Reply-To: <36368@nixpkgs.nixlore.dev>
References: <36368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36368#issuecomment-914387574
X-GitHub-Login: ulysses4ever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to post a simple but complete workaround here? On unstable, I'm doing
```
nix-shell -p 'python2.withPackages (p: [p.matplotlib])'
```
and it fails with collisions. Where do I put `ignoreCollisions = true` to make it work?

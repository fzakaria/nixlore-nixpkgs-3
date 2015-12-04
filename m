From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: Split into multiple derivations
Date: Fri, 04 Dec 2015 12:30:10 +0000
Message-ID: <11349.c161955671@nixpkgs.nixlore.dev>
In-Reply-To: <11349@nixpkgs.nixlore.dev>
References: <11349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11349#issuecomment-161955671
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails because of

```
hash mismatch in downloaded path ‘/nix/store/a45l8r0zqfr5jhqswqqcya28h59n63js-python2.7-setuptools-18.2’: expected 563b3d1b693c5579ef6f05544ff72fc30a26e13e506ee5265eea81081c331b6d, got 50db90fe916eca8cbba2f3a1a00dae35c4f3d40a25ff693487938bf38ae8ff3a
```

Does this error occur for you as well? It doesn't seem to be related to you changes, though.

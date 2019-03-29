From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bump patchelf to 0.10
Date: Fri, 29 Mar 2019 17:21:42 +0000
Message-ID: <58518.c478081224@nixpkgs.nixlore.dev>
In-Reply-To: <58518@nixpkgs.nixlore.dev>
References: <58518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58518#issuecomment-478081224
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil I also have, perhaps silly, questions on `patchelfUnstable`:

1. How do I install it with `nix-env`? `nix-env -f . -i patchelfUnstable` gives me:

```
error: selector 'patchelfUnstable' matches no derivations
```

UPD: OK nevermind, I was able to get it with explicit version requested: `nix-env -f . -i patchelf-0.10...`

2. Why do we need it at all if it's the exact same version? Should we drop it? (Perhaps I misunderstand the goal of having an "unstable" package in the tree; if so, do you have a link to documentation for me to chew on to understand it better?)

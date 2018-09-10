From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Mon, 10 Sep 2018 00:13:53 +0000
Message-ID: <43795.c419755651@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-419755651
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fosskers OK, I've managed to build `aura` statically by importing some of your packages manually and fixing some dependency versions.

See https://github.com/nh2/static-haskell-nix/commit/245cf2bc5fda229abfdce8cb40d2d011c0ba6280 for the changes I had to make. None of that will be needed once it's on Stackage and imported into nixpkgs.

Size:

```
9.4M	/nix/store/ix7d5fqn39n7ajniws8qhzv2rgjkm6bp-aura-2.0.0/bin/aura
```

Built binary for download: [aura-static-x86_64.zip](https://github.com/NixOS/nixpkgs/files/2364780/aura-static-x86_64.zip)

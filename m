From: "aycanirican" <aycanirican@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Added distributed-process 0.5.
Date: Sat, 21 Jun 2014 15:08:14 +0000
Message-ID: <3035.c46756032@nixpkgs.nixlore.dev>
In-Reply-To: <3035@nixpkgs.nixlore.dev>
References: <3035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3035#issuecomment-46756032
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay now it builds with ghc7.6.3. 

```
$ nix-env -iA haskellPackages.distributedProcess -f ./default.nix
replacing old `haskell-distributed-process-ghc7.6.3-0.5.0'
installing `haskell-distributed-process-ghc7.6.3-0.5.0'
```

How can I test it with ghc7.8?

From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hakellPackages_ghcHEAD doesn't build
Date: Sun, 11 Aug 2013 18:18:46 +0000
Message-ID: <822.c22462300@nixpkgs.nixlore.dev>
In-Reply-To: <822@nixpkgs.nixlore.dev>
References: <822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/822#issuecomment-22462300
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used:

```
    url = "http://darcs.haskell.org/ghcBuilder/uploads/tn23/ghc-7.7.20130811-src.tar.bz2";
    sha256 = "1jkks2nq9189vxim9lfiwmf3wrnxi834brv9kn9n31225f34qdyr";
```

But this fails to build the `time` package on my laptop, and fails to build on my remote server as it gets killed by `oom-killer`.

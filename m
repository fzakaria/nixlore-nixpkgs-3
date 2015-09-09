From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Wed, 09 Sep 2015 11:36:20 +0000
Message-ID: <287.c138883657@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-138883657
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thing: running `pkgs.texlive.combined.scheme-full` yields

```
these derivations will be built:
  /nix/store/r8bd246skkk7giyqpykbg4r9rs6r4j1k-texlive-combined-2015.drv
building path(s) ‘/nix/store/lsikwd96k6wsgxaby2i85dhvsa4a4z8g-texlive-combined-2015’
while setting up the build environment: executing ‘/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/bash’: Argument list too long
builder for ‘/nix/store/r8bd246skkk7giyqpykbg4r9rs6r4j1k-texlive-combined-2015.drv’ failed with exit code 1
error: build of ‘/nix/store/r8bd246skkk7giyqpykbg4r9rs6r4j1k-texlive-combined-2015.drv’ failed
```

I suspect this would be hard to fix...

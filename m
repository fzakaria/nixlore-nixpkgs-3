From: "dmalikov" <dmalikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: support hdevtools in haskellng infrastructure
Date: Mon, 04 May 2015 19:23:06 +0000
Message-ID: <7695.c98824198@nixpkgs.nixlore.dev>
In-Reply-To: <7695@nixpkgs.nixlore.dev>
References: <7695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7695#issuecomment-98824198
X-GitHub-Login: dmalikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not quite sure what is valid in this case, but here they are (inside development environment):

```
>> echo $NIX_GHCPKG
/nix/store/cfyb8l2qy8wzrv3kah02qgdjy6wir7b7-ghc-7.10.1/bin/ghc-pkg
>> echo $NIX_GHC_LIBDIR
/nix/store/cfyb8l2qy8wzrv3kah02qgdjy6wir7b7-ghc-7.10.1/lib/ghc-7.10.1
>> echo $NIX_GHC
/nix/store/cfyb8l2qy8wzrv3kah02qgdjy6wir7b7-ghc-7.10.1/bin/ghc
```

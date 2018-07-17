From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haddock-library fails due to invalid cabal file?
Date: Tue, 17 Jul 2018 06:53:26 +0000
Message-ID: <43638.c405478944@nixpkgs.nixlore.dev>
In-Reply-To: <43638@nixpkgs.nixlore.dev>
References: <43638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43638#issuecomment-405478944
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine:

~~~
$ nixpkgs-build -A haskellPackages.haddock-library
/nix/store/j867bs249ysh84wnz02j4fx984vxc80k-haddock-library-1.5.0.1
~~~

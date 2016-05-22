From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda cannot be used with AgdaStdlib from Nixpkgs
Date: Sun, 22 May 2016 20:53:25 +0000
Message-ID: <15617.c220855702@nixpkgs.nixlore.dev>
In-Reply-To: <15617@nixpkgs.nixlore.dev>
References: <15617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15617#issuecomment-220855702
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314, the new version adds a bunch of builtin modules. See the [release notes](http://hackage.haskell.org/package/Agda-2.5.1/changelog); it's one of the first things. Previously, there was just `Agda.Primitive`, and this was indeed handled in the `postInstall` phase.

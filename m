From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: Agda builder
Date: Wed, 03 Sep 2014 13:24:47 +0000
Message-ID: <3915.c54295544@nixpkgs.nixlore.dev>
In-Reply-To: <3915@nixpkgs.nixlore.dev>
References: <3915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3915#issuecomment-54295544
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwiegley Nice to see you around again!

The `ghcWithPackages` is only there for the `stdlib` package: they use a Haskell program to generate `Everything.agda` and it requires `filemanip` as one of the dependencies so I achieve this with `ghcWithPackages`. In usual scenario such as in `categories` you don't need to do this.

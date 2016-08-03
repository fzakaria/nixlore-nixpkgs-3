From: "despairblue" <despairblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elm 0.17.1 doesn't build
Date: Wed, 03 Aug 2016 09:06:58 +0000
Message-ID: <17424.c237184229@nixpkgs.nixlore.dev>
In-Reply-To: <17424@nixpkgs.nixlore.dev>
References: <17424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17424#issuecomment-237184229
X-GitHub-Login: despairblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bradediger  when applying your patch I get `error: undefined variable ‘aeson-pretty_0_7_2’ at /home/despairblue/git/nixpkgs/pkgs/development/compilers/elm/packages/elm-package.nix:25:11` 

Do I need to declare that specific version somewhere else as well?

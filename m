From: "bergey" <bergey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Customizing myEnvFun environment
Date: Fri, 19 Dec 2014 22:52:56 +0000
Message-ID: <5153.c67709307@nixpkgs.nixlore.dev>
In-Reply-To: <5153@nixpkgs.nixlore.dev>
References: <5153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5153#issuecomment-67709307
X-GitHub-Login: bergey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also wished for a way to customize PS1 inside myEnvFun environments.  This looks easy; I'll do it and open a PR.  @geerds, where would be a good place for docs?  Most of the docs I've seen for `myEnvFun` are blog posts or code comments.  Maybe: https://nixos.org/wiki/Howto_develop_software_on_nixos ?

The bash scripts that form `myEnvFun` are spread among:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/my-env/loadenv.sh
https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/my-env/default.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh

I haven't found what's overriding the aliases, yet.

From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: name collision in input Nix expressions, skipping ~/.nix-defexpr/channels_root/nixpkgs'
Date: Wed, 08 Aug 2018 18:07:29 +0000
Message-ID: <44721.c411499506@nixpkgs.nixlore.dev>
In-Reply-To: <44721@nixpkgs.nixlore.dev>
References: <44721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44721#issuecomment-411499506
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm no expert on nix without nixos, but you may find these useful:

1. [hydra](https://hydra.nixos.org/eval/1472554?filter=clang&compare=1472516&full=#tabs-still-succeed), where you can find the latest builds
2. [nixpkgs](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/compilers/llvm), where you can see that there is no clang 7 in nixpkgs atm. feel free to add it.
3. you seem to be on `unstable` already, as your channel's version is`nixpkgs-18.09-pre`
4. the users are probably `nixbldXXX`, which are the nix build users. they are just used for isolated, non-root builds.

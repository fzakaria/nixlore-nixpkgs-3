From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs Contributors Guide refers to unquoted variables
Date: Thu, 29 Jun 2017 10:56:44 +0000
Message-ID: <26951.c311932687@nixpkgs.nixlore.dev>
In-Reply-To: <26951@nixpkgs.nixlore.dev>
References: <26951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26951#issuecomment-311932687
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra This looks a lot like  "It's not a bug, it's a feature". 

It is a feature to change the location of the store, or are you also backing out of that? 

http://nixos.org/releases/nix/nix-0.12/manual/ contains, just as the current manual(!):

> Nix is a purely functional package manager. This means that it treats packages like values in purely functional programming languages such as Haskell — they are built by functions that don’t have side-effects, and they never change after they have been built. Nix stores packages in the Nix store, usually the directory /nix/store,

Note the word "usually", which implies that the location of the store is modifiable. I have never seen any version of Nix mention that this path *has* to be of a certain format. As such, I am *highly* disappointed by your reaction, which goes against a long history of telling people that they can modify the location of the nix store, as long as they build from source. 

See also https://stackoverflow.com/questions/29236953/can-nix-be-installed-in-a-different-location-other-than-nix for further communication supporting my theory.

In short, unless you can demonstrate that $out was ever subject to any particular grammar, you are just being *obnoxious*. 

@7c6f434c That sounds like "It is hard, so let's all pretend there is no bug".

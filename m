From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-modules: fix naming: "_" -> "-"
Date: Thu, 03 Sep 2015 07:08:35 +0000
Message-ID: <8705.c137356719@nixpkgs.nixlore.dev>
In-Reply-To: <8705@nixpkgs.nixlore.dev>
References: <8705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8705#issuecomment-137356719
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The origin of my initiative is that I have a script that converts RPM specification files to nix package definitions. The RPM specifications used dashes for naming ocaml modules, as do DEB files and the macports repository. Of course that's not an argument as, e.g., Arch Linux is using the original package name.

Do you know how if there is a nixpkgs specific naming convention for a large collection like, e.g., all the Haskell packages? Maybe the same could be adapted for ocaml as well. If it's simply upstream names, then I declare defeat and I'm very sorry for all the trouble! ;)

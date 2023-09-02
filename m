From: "toraritte" <toraritte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document what callPackage does and its preconditions
Date: Sat, 02 Sep 2023 11:27:00 +0000
Message-ID: <36354.c1703806583@nixpkgs.nixlore.dev>
In-Reply-To: <36354@nixpkgs.nixlore.dev>
References: <36354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36354#issuecomment-1703806583
X-GitHub-Login: toraritte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having an unhealthy obsession trying to understand Nix basics from time to time, here are some notes regarding `callPackage`:

+ `summer of nix` [callPackage, a tool for the lazy](https://summer.nixos.org/blog/callpackage-a-tool-for-the-lazy/)

   Just found this looking up my notes - didn't even know that such a write-up existed. Have only been able to rush through it, but it looks like the most comprehensive treatise on the topic. Perhaps the corresponding [pull request #41](https://github.com/NixOS/nixos-summer/pull/41) in the Summer of Nix repo is worth a glance too.

+ `stackoverflow` [Where is `callPackage` defined in the Nixpkgs repo (or how to find Nix lambda definitions in general)? w](https://stackoverflow.com/questions/56121361/where-is-callpackage-defined-in-the-nixpkgs-repo-or-how-to-find-nix-lambda-de)

+ `nixos discourse` [Where is `callPackage` defined exactly? (part 2)](https://discourse.nixos.org/t/where-is-callpackage-defined-exactly-part-2/12524/6)

Tangential:

+ `stackoverflow` [Nix: what's the concrete difference between nixpkgs and nixpkgs.pkgs?](https://stackoverflow.com/questions/33233675/nix-whats-the-concrete-difference-between-nixpkgs-and-nixpkgs-pkgs)

+ `stackoverflow` [nix - Why is `functionArgs` implemented twice? (i.e, as a primop and in `lib`)](https://stackoverflow.com/questions/66201847/why-is-functionargs-implemented-twice-i-e-as-a-primop-and-in-lib)

+ `stackoverflow` [nixpkgs - How does Nix's "callPackage" call functions defined without an ellipsis?](https://stackoverflow.com/questions/46083266/how-does-nixs-callpackage-call-functions-defined-without-an-ellipsis)

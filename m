From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do you work around broken haskell packages?
Date: Tue, 07 Apr 2020 05:07:55 +0000
Message-ID: <83383.c610176371@nixpkgs.nixlore.dev>
In-Reply-To: <83383@nixpkgs.nixlore.dev>
References: <83383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83383#issuecomment-610176371
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using everything I've learned about nix up to this point including looking at all resources everyone posted (thanks!) I ran into another wall detailed in discourse at [Failing to override network dependency for bson](https://discourse.nixos.org/t/failing-to-override-network-dependency-for-bson/6588).

I want to transition from using stack for most Haskell projects to nix and help others do the same if I gain the benefits I believe I will, but walls like this and lack of resources make me wonder if that's possible.

That's the reason for me posting this issue. Hopefully this concrete example will let us figure out where the gaps are and improve documentation for others trying to migrate to using Nix instead of Stack as well.

As a last note I want to say that I've looked at the manual and I even went into the nixpkgs source code to 
try and figure things out. I suppose if I knew how to print out the derivations after a function like `developPackage` modifies them I could figure it all out even in the absence of better documentation for these specific cases.

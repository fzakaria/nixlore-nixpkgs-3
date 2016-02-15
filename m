From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DOC: Overview of Nixpkgs/channels/Hydra/tests
Date: Mon, 15 Feb 2016 13:34:31 +0000
Message-ID: <11263.c184210791@nixpkgs.nixlore.dev>
In-Reply-To: <11263@nixpkgs.nixlore.dev>
References: <11263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11263#issuecomment-184210791
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 

How about...
1. Nix reference guide, as we have it now
2. NixOS reference guide as we have it now
3. Introduction to Nix, a new guide with introductions to Nix, NixOS and modules, Hydra, Haskell on Nix, Python on Nix, and so on. Each their own chapter. And an overview chapter, in which the content of this PR would fit in.
4. Nixpkgs reference guide, that describes how it can be used, documents specific modules, specific functions, specific constructs, and so on.
5. Nixpkgs contributing/style guide.

Separately we could perhaps have something with tips and tricks, although I'm not such a fan of that.

From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: All boot libraries get added to pkgdb
Date: Sun, 08 Jul 2018 19:13:01 +0000
Message-ID: <42069.c403309645@nixpkgs.nixlore.dev>
In-Reply-To: <42069@nixpkgs.nixlore.dev>
References: <42069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42069#issuecomment-403309645
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`closePropagation` needs an overhaul to match the `findInputs` changes I made for cross.

Without or with those changes, we can solve this problem by making `generic-builder.nix` only pick up base libraries from @kirelagin's base library outputs I'd think.

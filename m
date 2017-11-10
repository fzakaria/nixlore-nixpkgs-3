From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 10 Nov 2017 10:34:43 +0000
Message-ID: <31150.rc150202234@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.fc84be39c6b1@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.fc84be39c6b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r150202234
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/carnix.nix b/pkgs/build-support/rust/carnix.nix
> @@ -0,0 +1,536 @@
> +{ pkgs, ... }:

What is this file for? Give it a header explaining its purpose, as well as its structure. The top part consists of functions, and the there are derivations, right? The other files could use headers as well.

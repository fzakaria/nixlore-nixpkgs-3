From: "bergey" <bergey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add haskell diagrams-builder package and its wrapper.
Date: Mon, 05 Jan 2015 13:36:16 +0000
Message-ID: <5585.c68708028@nixpkgs.nixlore.dev>
In-Reply-To: <5585@nixpkgs.nixlore.dev>
References: <5585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5585#issuecomment-68708028
X-GitHub-Login: bergey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jraygauthier Thanks!  As an alternative to the wrapper, `diagrams-builder` inside `nix-shell` picks up Haskell packages available in the subshell, with `eval "$configurePhase"`.  This is how I build the Diagrams website.  (I think having the wrapper also is fine.)

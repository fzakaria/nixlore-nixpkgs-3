From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: base-noprelude needs to track the version of base
Date: Fri, 04 May 2018 08:23:58 +0000
Message-ID: <39741.c386535406@nixpkgs.nixlore.dev>
In-Reply-To: <39741@nixpkgs.nixlore.dev>
References: <39741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39741#issuecomment-386535406
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose we could add the necessary versions for GHC 8.0.2 and 8.2.2 to the `extra-packages` stanza of 
`pkgs/development/haskell-modules/configuration-hackage2nix.yaml` to include them in the package set. Would you like to submit a PR?

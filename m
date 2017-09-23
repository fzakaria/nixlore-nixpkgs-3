From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing haskellPackages.yst fails
Date: Sat, 23 Sep 2017 10:28:09 +0000
Message-ID: <29552.c331625242@nixpkgs.nixlore.dev>
In-Reply-To: <29552@nixpkgs.nixlore.dev>
References: <29552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29552#issuecomment-331625242
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cabal "jail break" just removes *all* version bounds. You can also override its aeson version -- there are examples in the configuration file.

If the latest version of yst works with the latest version of all its dependencies, the best course of action is probably to override it in your personal/project configuration, until your preferred nix channel updates with the fixed version.

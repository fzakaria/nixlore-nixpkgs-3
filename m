From: "fubarbaz" <fubarbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build profiling libraries in 'haskellPackages' by default?
Date: Wed, 01 Feb 2017 11:24:11 +0000
Message-ID: <22340.c276634155@nixpkgs.nixlore.dev>
In-Reply-To: <22340@nixpkgs.nixlore.dev>
References: <22340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22340#issuecomment-276634155
X-GitHub-Login: fubarbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't really a community discussion, is it? Whoever is paying for Hydra can decide this unilaterally. 

Technically, it would probably be possible to modify GHC such that it would output both profiling and non-profiling in once pass, if anyone wanted to do any engineering on it, that is.

From: "scolobb" <scolobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Oh My Zsh, Romanian aspell dictionary, Montserrat font.
Date: Tue, 01 Mar 2016 21:57:18 +0000
Message-ID: <13520.c190923826@nixpkgs.nixlore.dev>
In-Reply-To: <13520@nixpkgs.nixlore.dev>
References: <13520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13520#issuecomment-190923826
X-GitHub-Login: scolobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These kinds of usage instructions are generally inappopriate in Nix packages, since the user probably won't see them anyway. 

I removed installation instructions from `installPhase` of `oh-my-zsh-git` and moved it into the `longDescription` of the package.

> No periods at the end of descriptions, and don't repeat the package name (i.e. "A framework for managing your zsh configuration" is enough).

Fixed.

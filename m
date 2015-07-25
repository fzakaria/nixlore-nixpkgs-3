From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc can fail to find header files (and libraries?) when building packages
Date: Sat, 25 Jul 2015 12:52:15 +0000
Message-ID: <8676.c124844339@nixpkgs.nixlore.dev>
In-Reply-To: <8676@nixpkgs.nixlore.dev>
References: <8676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8676#issuecomment-124844339
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat See https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/rustc/generic.nix#L139

Even though I worked around the problem, it may very well reappear in the same package or in different packages. 
But most importantly, I found this extremely hard to debug and it caused me to waste a lot of time, which was very frustrating... I would expect other maintainers to have similar problems (unless they're already aware of this bug) .

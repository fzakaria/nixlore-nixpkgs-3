From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-zsh-completions: 0.3.6 -> 0.3.7, nix-bash-completions: 0.6.1 -> 0.6.2
Date: Thu, 11 Jan 2018 08:29:12 +0000
Message-ID: <33595.c356861694@nixpkgs.nixlore.dev>
In-Reply-To: <33595@nixpkgs.nixlore.dev>
References: <33595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33595#issuecomment-356861694
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, misread it a bit. I'm guessing we can't backport this when https://github.com/NixOS/nixpkgs/commit/f79d69113e4231596335c68c934c7404c172ec0e isn't packported too (which is the one that would cause bash startup time to increase). I'm guessing the best thing is to wait?

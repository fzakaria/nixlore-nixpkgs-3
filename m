From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added YNAB paid wine package.
Date: Wed, 29 Apr 2015 10:03:33 +0000
Message-ID: <7597.c97376131@nixpkgs.nixlore.dev>
In-Reply-To: <7597@nixpkgs.nixlore.dev>
References: <7597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7597#issuecomment-97376131
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The separate repository looks like a great idea to me.

That's one of the nice
attributes of nix; the ease at which one can bring new packages the existing
set. This is exactly what I do when I develop packages.

I assume with this
kind of solution one would bring the packages he wants using his config. One
can bring the packages into scope by importing the repository either using relative
paths or by changing the setup so that `import <nixpkgs-contrib>` is possible.

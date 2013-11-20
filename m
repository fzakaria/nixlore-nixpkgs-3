From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: Propagate cabal dependencies to user env
Date: Wed, 20 Nov 2013 21:45:58 +0000
Message-ID: <1240.c28934394@nixpkgs.nixlore.dev>
In-Reply-To: <1240@nixpkgs.nixlore.dev>
References: <1240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1240#issuecomment-28934394
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using ghcWithPackages: I can only see modules from xmonad 

ghcWithPackages should see exactly those packages that you pass as
arguments to the expression (and their dependencies). How did you create
the ghcWithPackages environment?

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create a keybase-bin nixpkg based on the keybase binary releases
Date: Tue, 01 Aug 2017 04:55:23 +0000
Message-ID: <27825.c319267524@nixpkgs.nixlore.dev>
In-Reply-To: <27825@nixpkgs.nixlore.dev>
References: <27825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27825#issuecomment-319267524
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also don't see what effort there was to unify the three components, because you just added a file but didn't change the three other packages. Also this file does nothing without being included in /pkgs/top-level/all-packages.nix.

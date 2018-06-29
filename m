From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xsession: check for env vars
Date: Fri, 29 Jun 2018 15:10:04 +0000
Message-ID: <42677.c401384014@nixpkgs.nixlore.dev>
In-Reply-To: <42677@nixpkgs.nixlore.dev>
References: <42677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42677#issuecomment-401384014
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for contributing to Nix.

Since you are using the XDG variables for the data path, how about ```XDG_CACHE_HOME``` for the default location of the compose cache (if xcomposecache isn't set)?

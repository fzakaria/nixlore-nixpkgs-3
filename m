From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages for packages with multiple outputs
Date: Wed, 04 Apr 2018 19:07:06 +0000
Message-ID: <24717.c378711431@nixpkgs.nixlore.dev>
In-Reply-To: <24717@nixpkgs.nixlore.dev>
References: <24717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24717#issuecomment-378711431
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why can't nix-env and etc just use pkgs.buildEnv

Something like this is probably coming in the future. Note that "buildEnv" calls a perl script and we have been trying to get rid of the perl dependency in Nix. But a 'builtin' buildEnv written in C or Bash would definitely be useful.

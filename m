From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-neovim: 0.0.38 -> 0.1.7
Date: Thu, 28 Apr 2016 11:42:34 +0000
Message-ID: <14958.c215398658@nixpkgs.nixlore.dev>
In-Reply-To: <14958@nixpkgs.nixlore.dev>
References: <14958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14958#issuecomment-215398658
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gilligan if things break when you update something that is related :) to proceed please fix the build of neovim-gui and use the source from https://github.com/neovim/python-gui ... it should be hard to get it up and running.

as for the python3.5 i'm not sure if python 3.5 is supported, if it is then we need to report the problem upstream and disable building for python 3.5 meanwhile. or if python 3.5 is unsupported then we disabled it for this version.

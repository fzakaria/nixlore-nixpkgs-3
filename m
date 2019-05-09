From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Make all usage of python2Packages explicit
Date: Thu, 09 May 2019 11:15:22 +0000
Message-ID: <61142.c490861538@nixpkgs.nixlore.dev>
In-Reply-To: <61142@nixpkgs.nixlore.dev>
References: <61142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61142#issuecomment-490861538
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1: on this approach since it adds a huge amount of clutter to `all-packages.nix`. Much better to change Nix expressions to take `python2Packages` as an argument.

From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.vtk: can't be used to satisfy a dep on vtk due to missing packaging metadata
Date: Thu, 09 Apr 2020 05:15:17 +0000
Message-ID: <84774.c611332733@nixpkgs.nixlore.dev>
In-Reply-To: <84774@nixpkgs.nixlore.dev>
References: <84774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84774#issuecomment-611332733
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked around this issue for mayavi too: https://github.com/NixOS/nixpkgs/blob/f5a65df77c1a142ebbfbd5bc32cbe445fb5c3b13/pkgs/development/python-modules/mayavi/default.nix#L17
Probably should be fixed in vtk itself.

From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conda doesn't work ("relocation error: /usr/lib/libc.so")
Date: Sun, 21 Oct 2018 14:20:32 +0000
Message-ID: <48780.c431672886@nixpkgs.nixlore.dev>
In-Reply-To: <48780@nixpkgs.nixlore.dev>
References: <48780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48780#issuecomment-431672886
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running conda outside the conda-shell seems to work though.. but note the instructions here: https://github.com/rydnr/nixpkgs/blob/c510ac8bbd389a2dc205df4471a6b4807f2b9527/pkgs/tools/package-management/conda/default.nix#L26

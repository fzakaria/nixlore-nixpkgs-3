From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] jupyter editor including extensions
Date: Tue, 20 Nov 2018 20:58:42 +0000
Message-ID: <50858.c440427150@nixpkgs.nixlore.dev>
In-Reply-To: <50858@nixpkgs.nixlore.dev>
References: <50858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50858#issuecomment-440427150
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MMesch currently this PR allows you to `nix-shell -I nixpkgs=<path to nixpkgs> -p nodePackages."@jupyterlab/toc"` and you have the extension with all dependencies in `node_modules`. Would be happy to get additional feedback if you have time to experiment with `labextension link`

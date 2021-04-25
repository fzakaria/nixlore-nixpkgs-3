From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lektor: JavaScript files (and maybe other "static" files) missing
Date: Sun, 25 Apr 2021 07:18:08 +0000
Message-ID: <85476.c826272606@nixpkgs.nixlore.dev>
In-Reply-To: <85476@nixpkgs.nixlore.dev>
References: <85476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85476#issuecomment-826272606
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[The Nix expression for JupyterHub](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/jupyterhub/default.nix) replaces npm dependencies with prefetched version.  Can we use similar method?

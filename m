From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyterlab 1.0.4 fails to build, citing missing `tornado` version which exists
Date: Sun, 25 Aug 2019 03:22:53 +0000
Message-ID: <65625.c524596992@nixpkgs.nixlore.dev>
In-Reply-To: <65625@nixpkgs.nixlore.dev>
References: <65625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65625#issuecomment-524596992
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get the overlay provided by @veprbl working... though I had to install it from the repl (`:i`)
In addition, when evaluating from the repl, it seemed to only be accessible from `python37.pkgs` and not `python37Packages`
Any thoughts on why this is the case, and why the packages in the overlay might not have propagated?
[Here](https://github.com/evanjs/nixos_cfg/commit/a7813beb3019bc39fcd6e2738342a876f9aabb0a) is my overlay setup

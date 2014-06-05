From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: myEnvFun for IPython with Nix on openSuse host
Date: Thu, 05 Jun 2014 08:00:15 +0000
Message-ID: <2818.c45191321@nixpkgs.nixlore.dev>
In-Reply-To: <2818@nixpkgs.nixlore.dev>
References: <2818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2818#issuecomment-45191321
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman : Can you advise me on a quick-fix for this problem? I tried exporting the environment variable `GDK_PIXBUF_MODULE_FILE` with the path to the gdk-pixbuf `loaders.cache` in the nix-store. That didn't work. I also tried symlinking `/lib/gdk-pixbuf-loaders-2.0` to the corresponding path in the nix-store, which didn't work either.

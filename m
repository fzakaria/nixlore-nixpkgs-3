From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gup: 0.5.5 -> 0.6.0 and extract src into JSON
Date: Sat, 31 Dec 2016 09:18:56 +0000
Message-ID: <21516.c269856983@nixpkgs.nixlore.dev>
In-Reply-To: <21516@nixpkgs.nixlore.dev>
References: <21516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21516#issuecomment-269856983
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>..which relies on [a script](https://github.com/timbertson/app-customisations/blob/master/bin/nix-prefetch-src) in https://github.com/timbertson/app-customisations/ being on `$PATH`. One day I might package it for easy public use, but I haven't put in that effort yet.

What about just putting it into `maintainers/scripts/timbertson/nix-prefetch-src` and calling it via a relative path?

I think right now NixPkgs has exactly one instance of `.gitignore` (at the top level) and I am not sure I want to change that…

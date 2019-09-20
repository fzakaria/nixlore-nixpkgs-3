From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redo-apenwarr: update to release 0.42 and added docs and checks
Date: Fri, 20 Sep 2019 20:33:12 +0000
Message-ID: <65457.c533699512@nixpkgs.nixlore.dev>
In-Reply-To: <65457@nixpkgs.nixlore.dev>
References: <65457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65457#issuecomment-533699512
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the package build because the source URL does not exist. See https://hydra.nixos.org/build/100923596 . Fixing in #69165 

I'm also slightly confused as to why beautifulsoup was copy-pasted for that package and not e.g. added in `pkgs/development/python-modules`.

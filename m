From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can NixOS be easier to install into baremetal?
Date: Sun, 08 Apr 2018 08:56:57 +0000
Message-ID: <38499.c379533215@nixpkgs.nixlore.dev>
In-Reply-To: <38499@nixpkgs.nixlore.dev>
References: <38499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38499#issuecomment-379533215
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The biggest issue is most "normal" people don't know how to parition and setup mounts.

A solution for "normal" people could be to read [installation instructions](https://nixos.org/nixos/manual/index.html#sec-installation) for NixOS.  As to partitioning, there exist graphical partitioning tools, there is no need IMO for the installer to take care of this.  (Personally, i keep falling back to `gdisk` as the most reliable and predictable tool for me.)

It is possible though that the installation instructions could be simplified or clarified further, with precise recipes for some common cases (maybe adding a screencast?).

For me, installing NixOS is the easy part, but configuring it afterwords is tricky. I am still using it mostly for experiments because i cannot get rid of some glitches. So, i see little point in making a graphical installer that allows to easily select some basic options without editing `configuration.nix` because afterwards the user will need to edit it anyway.

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: xelatex doesn't see fonts
Date: Fri, 31 Mar 2017 08:19:22 +0000
Message-ID: <24485.c290648207@nixpkgs.nixlore.dev>
In-Reply-To: <24485@nixpkgs.nixlore.dev>
References: <24485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24485#issuecomment-290648207
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might work with `FONTCONFIG_FILE = pkgs.makeFontsConf { ... }`.  See nixpkgs for non-TeX examples, but I sadly don't remember the state of fontconfig support in our `texlive`.  EDIT: I *think* this isn't Darwin-specific but completely general.

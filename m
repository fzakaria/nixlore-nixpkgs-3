From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Datefudge
Date: Thu, 30 Jun 2016 07:13:00 +0000
Message-ID: <16610.c229578447@nixpkgs.nixlore.dev>
In-Reply-To: <16610@nixpkgs.nixlore.dev>
References: <16610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16610#issuecomment-229578447
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer: it works for me on NixOS too, so at least there we could get things working again. 
The segfault happens on Debian.

Indeed one of the things the Nix recipe does is change the installer which involves a small  permission related snippet.

I guess the dpkg can go - in the Makefile this only serves to get the version number from the Debian metadata also included.

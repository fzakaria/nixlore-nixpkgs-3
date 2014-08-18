From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Clementine bugfix and enhancements
Date: Mon, 18 Aug 2014 00:09:29 +0000
Message-ID: <3624.c52440293@nixpkgs.nixlore.dev>
In-Reply-To: <3624@nixpkgs.nixlore.dev>
References: <3624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3624#issuecomment-52440293
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am testing clementine on a NixOS system.

The various plugin packages are added as buildInputs for every other package that uses them in nixpkgs, assuming we want to maintain support for non NixOS systems wouldn't this be preferable? Then anyone running nixos could install gst_plugins_bad/gst_plugins_ugly separately if they didn't want to rebuild the package.

From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages dependency resolution is broken
Date: Fri, 04 Mar 2016 21:48:16 +0000
Message-ID: <12962.c192483473@nixpkgs.nixlore.dev>
In-Reply-To: <12962@nixpkgs.nixlore.dev>
References: <12962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12962#issuecomment-192483473
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdorman, yes, I believe the installation _is_ inconsistent. Nix installs magit 20160219.1702, but magit-popup 2.3.1. These two versions don't fit.

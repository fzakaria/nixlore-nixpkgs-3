From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: allow adding meta info; fetchFrom*: add meta.homepage
Date: Mon, 25 May 2015 11:21:39 +0000
Message-ID: <7973.c105213473@nixpkgs.nixlore.dev>
In-Reply-To: <7973@nixpkgs.nixlore.dev>
References: <7973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7973#issuecomment-105213473
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you read the commit message?

1) This costs nothing.
2) Allows adding homepages in mass. I have a WIP branch
https://github.com/NixOS/nixpkgs/compare/master...oxij:emacs-packages-cleanup
that does this to all the emacs packages.
3) All that assumes we want packages to have nice metas.

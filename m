From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement permittedUnfreePackages
Date: Fri, 15 Feb 2019 15:20:44 +0000
Message-ID: <55674.c464087647@nixpkgs.nixlore.dev>
In-Reply-To: <55674@nixpkgs.nixlore.dev>
References: <55674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55674#issuecomment-464087647
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#44518 :)

However, in my local branch I now just set the default predicate to compare via a regexp, because comparing by name is not enough sometimes, e.g. drivers/firmwares usually list both version and kernel version in the name and sometimes you want to whitelist only a specific firmware version for all kernel versions.

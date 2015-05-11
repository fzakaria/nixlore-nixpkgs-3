From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP] Switch to gcc 5
Date: Mon, 11 May 2015 12:01:54 +0000
Message-ID: <7807.c100886352@nixpkgs.nixlore.dev>
In-Reply-To: <7807@nixpkgs.nixlore.dev>
References: <7807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7807#issuecomment-100886352
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With GCC 5 you also get the "benefit" of all the new bugs :-)

GCC 4.9 has been out for a year, so it's likely to be more stable than 5.1, and most package breakage will have been fixed in the meantime. It also doesn't involve an ABI change so it should be a fairly uncomplicated update.

But I just noticed you're using `release-small.nix`, so I have no problem with building it on Hydra. (Main problem lately is disk space, but a small release shouldn't eat up much...)

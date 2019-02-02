From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgconfig: rename to pkg-config
Date: Sat, 02 Feb 2019 21:26:52 +0000
Message-ID: <55094.c460000486@nixpkgs.nixlore.dev>
In-Reply-To: <55094@nixpkgs.nixlore.dev>
References: <55094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55094#issuecomment-460000486
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, glad to see that I am not alone :) There are more packages that don't map 1:1 with their pname by the way.

I think you are right, since pkg-config is used in the bootstrap, evaluation fails if it's in in the aliases.nix.

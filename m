From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcWithPackages: change name to differentiate from ghc
Date: Wed, 30 Sep 2015 12:39:41 +0000
Message-ID: <10153.c144384345@nixpkgs.nixlore.dev>
In-Reply-To: <10153@nixpkgs.nixlore.dev>
References: <10153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10153#issuecomment-144384345
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `$name` attribute must match the ID string that GHC has been built with. I'm not sure what happens if we change that attribute.

From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update pykms to 20190611, adapt pykms service
Date: Thu, 20 Feb 2020 13:14:13 +0000
Message-ID: <80363.c589016311@nixpkgs.nixlore.dev>
In-Reply-To: <80363@nixpkgs.nixlore.dev>
References: <80363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80363#issuecomment-589016311
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couple of things:

1. You need to do `git cherry-pick -x [commit]` to get the reference
2. We also need the nixos changes as the binary name has changed: 08f68313a47 and 81cd220c671

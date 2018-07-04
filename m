From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The tarball job doesn't fit memory anymore
Date: Wed, 04 Jul 2018 14:32:02 +0000
Message-ID: <43015.c402495898@nixpkgs.nixlore.dev>
In-Reply-To: <43015@nixpkgs.nixlore.dev>
References: <43015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43015#issuecomment-402495898
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my IRC log in 2014:
```
17:00 < niksnut> Lethalman: btw, I did a build of Nix/Hydra against boehm-gc with --enable-large-config
17:01 < niksnut> it made the warning messages go away, but it made memory use go up from 3.8 to 4.9 GB 
```
However that could have been a random fluctuation.

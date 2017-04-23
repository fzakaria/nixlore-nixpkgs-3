From: "asppsa" <asppsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages for packages with multiple outputs
Date: Sun, 23 Apr 2017 16:14:36 +0000
Message-ID: <24717.c296454079@nixpkgs.nixlore.dev>
In-Reply-To: <24717@nixpkgs.nixlore.dev>
References: <24717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24717#issuecomment-296454079
X-GitHub-Login: asppsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit confused.  `man nix-env` says: "By default all outputs are installed for each derivation. That can be reduced by setting meta.outputsToInstall."  However, this issue states that only "out" will be installed by default, and it sounds like `meta.outputsToInstall` is rather used to grow the ouputs, instead of reducing them.

Is the manpage for nix-env out of date, perhaps?

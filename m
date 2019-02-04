From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could Hydra build haskell packages for the latest compiler on release branches?
Date: Mon, 04 Feb 2019 17:09:34 +0000
Message-ID: <34666.c460329843@nixpkgs.nixlore.dev>
In-Reply-To: <34666@nixpkgs.nixlore.dev>
References: <34666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34666#issuecomment-460329843
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2

> Could anybody indicate how this can be done in nixpkgs?

Hydra builds are typically enabled by addding an appropriate entry to `pkgs/top-level/release.nix`. For example: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/release.nix#L183-L184.

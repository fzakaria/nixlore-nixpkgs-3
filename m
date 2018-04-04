From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.black: init at 18.4a0
Date: Wed, 04 Apr 2018 16:48:07 +0000
Message-ID: <38386.r109409186@nixpkgs.nixlore.dev>
In-Reply-To: <38386@nixpkgs.nixlore.dev>
References: <38386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38386#pullrequestreview-109409186
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If I understand correctly, `black` doesn't provide a python module. In that case, it must be moved to e.g. `pkgs/development/tools/black` and called from `all-packages.nix`.

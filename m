From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim plugins: refactor and regenerate
Date: Mon, 01 Jun 2015 20:34:20 +0000
Message-ID: <8110.c107699090@nixpkgs.nixlore.dev>
In-Reply-To: <8110@nixpkgs.nixlore.dev>
References: <8110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8110#issuecomment-107699090
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_(Seriously, GitHub? I can't search for "fetchFromGitHub ="?)_

I forgot it's [just a wrapper](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L374) around `fetchurl`. Efficient, but inflexible.

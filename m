From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Travis PR builds get killed in nix-instantiate of `eval-release.nix` while building nixpkgs-tarball-17.09pre1234.abcdef.drv
Date: Fri, 24 Mar 2017 17:32:13 +0000
Message-ID: <24200.c289090221@nixpkgs.nixlore.dev>
In-Reply-To: <24200@nixpkgs.nixlore.dev>
References: <24200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24200#issuecomment-289090221
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I think `eval-release` could be made less hungry by running 27 evaluations one after another (a-z and non-alpha first character in the top-level attribute name)…

From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update simgrid 3.19.1 -> 3.20 + parallel tests + enable darwin
Date: Fri, 03 Aug 2018 16:30:24 +0000
Message-ID: <42721.c410307026@nixpkgs.nixlore.dev>
In-Reply-To: <42721@nixpkgs.nixlore.dev>
References: <42721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42721#issuecomment-410307026
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We handle this logic already on setup.sh:

https://github.com/NixOS/nixpkgs/blob/e46e7f44c22fcf328d62c10152926852e6e4b896/pkgs/stdenv/generic/setup.sh#L624-L631

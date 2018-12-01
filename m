From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fedpkg: remove unneeded patch
Date: Sat, 01 Dec 2018 22:28:01 +0000
Message-ID: <51229.c443463597@nixpkgs.nixlore.dev>
In-Reply-To: <51229@nixpkgs.nixlore.dev>
References: <51229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51229#issuecomment-443463597
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated fedpkg with `buildPythonApplication`, and checked the binaries are working 

Also, I did try to update it, but  that it's going to take a bit of time: https://github.com/nixos/nixpkgs/commit/3c1823c9838, because they don't quite follow the standard python packaging. I think that can go in another PR.

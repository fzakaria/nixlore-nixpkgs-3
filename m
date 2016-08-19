From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freetype: 2.6.2 -> 2.6.5
Date: Fri, 19 Aug 2016 06:54:16 +0000
Message-ID: <17770.c240942555@nixpkgs.nixlore.dev>
In-Reply-To: <17770@nixpkgs.nixlore.dev>
References: <17770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17770#issuecomment-240942555
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds by Travis fail while building openjdk, but `nix-build --attr pkgs.openjdk.all ./` succeeds when I run it with my local freetype-fixes branch. It is probably related to the Infinality patches for openjdk, but I cannot do more thorough testing because mass rebuilds take too much time to complete.

From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zexy: fix build
Date: Sat, 12 Aug 2017 18:04:48 +0000
Message-ID: <28202.c321996704@nixpkgs.nixlore.dev>
In-Reply-To: <28202@nixpkgs.nixlore.dev>
References: <28202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28202#issuecomment-321996704
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `LD=CXX` in `preBuild` is probably the nicer solution.

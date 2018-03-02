From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amd-hybrid-graphics module: remove
Date: Fri, 02 Mar 2018 10:48:38 +0000
Message-ID: <33915.c369888915@nixpkgs.nixlore.dev>
In-Reply-To: <33915@nixpkgs.nixlore.dev>
References: <33915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33915#issuecomment-369888915
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I'd *suggest* just keeping it in your own nixos config repo — having it inside nixpkgs upstream made it harder to use for me (and I basically never used it in its upstream form because the fix took so long to merge). That said, I'm not vehemently opposed to its reinclusion either.

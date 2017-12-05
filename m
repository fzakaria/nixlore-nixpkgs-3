From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revive multiple outputs for Haskell packages.
Date: Tue, 05 Dec 2017 10:56:55 +0000
Message-ID: <32112.c349269486@nixpkgs.nixlore.dev>
In-Reply-To: <32112@nixpkgs.nixlore.dev>
References: <32112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32112#issuecomment-349269486
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nc6, are you sure that you're actually building the branch you intend to build? I.e. does the `-I .` flag really achieve what it's intended to? It looks to me like you mean to use `-I nixpkgs=$PWD`, but obviously I cannot know for sure. All I can say is that this very example fails when I run it on my machine,

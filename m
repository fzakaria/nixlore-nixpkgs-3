From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concatMap: reimplement using foldl'
Date: Wed, 10 Aug 2016 09:44:28 +0000
Message-ID: <17626.c238817543@nixpkgs.nixlore.dev>
In-Reply-To: <17626@nixpkgs.nixlore.dev>
References: <17626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17626#issuecomment-238817543
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does Nix some optimizations here due to lazy evaluation so that there is a single loop in `concatMap`?

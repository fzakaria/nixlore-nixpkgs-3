From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild boot fails when xorg-server build script tries to open directories under /var/tmp
Date: Wed, 19 Oct 2016 15:35:04 +0000
Message-ID: <19673.c254850504@nixpkgs.nixlore.dev>
In-Reply-To: <19673@nixpkgs.nixlore.dev>
References: <19673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19673#issuecomment-254850504
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda 
1. it happens _with_ and _without_ `useSandbox = true;`
2. it happens _with_ and _without_ setting `xkbOptions`

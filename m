From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaosd: init at 0.2.7-9-g177589f
Date: Sun, 21 Oct 2018 16:45:57 +0000
Message-ID: <48338.c431684240@nixpkgs.nixlore.dev>
In-Reply-To: <48338@nixpkgs.nixlore.dev>
References: <48338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48338#issuecomment-431684240
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Renaud, Yes I am [using it](https://github.com/unode/MouseWarp) and since it worked out of the box with minimal effort I found no reason not to include it in nixpkgs. It's present in [other distros](https://repology.org/metapackage/libaosd/versions) and some software builds on it.

I don't think age should be a major blocker as long as it works. Which is to say that if something does break and is not easily fixed, it would be a candidate for removal. For now it's all in the green.

I also saw that there are [aosd haskell bindings in nixpkgs](https://nixos.org/nixos/packages.html#libaosd) but I didn't find a standalone `libaosd`.

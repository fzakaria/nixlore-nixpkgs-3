From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's packageOverrides isn't composable
Date: Mon, 28 Dec 2020 03:09:41 +0000
Message-ID: <44426.c751558559@nixpkgs.nixlore.dev>
In-Reply-To: <44426@nixpkgs.nixlore.dev>
References: <44426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44426#issuecomment-751558559
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What should I do when defining overlays for nix flake workflow? If I follow the instruction at https://discourse.nixos.org/t/makeextensibleasoverlay/7116/5, then I can make overlays in _my_ Python flake projects recomposable, but what if:

1. I want to use someone else's Python flake project that does not conform to the recommendation in the discourse post
2. I need to include non-Python based derivations in my overlay

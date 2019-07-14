From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib: introduce `forEach` = flip map
Date: Sun, 14 Jul 2019 20:31:55 +0000
Message-ID: <64723.c511233135@nixpkgs.nixlore.dev>
In-Reply-To: <64723@nixpkgs.nixlore.dev>
References: <64723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64723#issuecomment-511233135
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth I agree with your sarcasm! But OTOH I'd want `flip map` instead of `map` here:

https://github.com/NixOS/nixpkgs/blob/f3282c8/nixos/modules/services/web-servers/nginx/default.nix#L656

We can try to amend documentation, to teach people about `flip map` idiom from start. But we still have lots of non-functional people around, who are not used to *reading* `flip`-ed code.

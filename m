From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Miscellaneous: Don't use mkEnableOption
Date: Wed, 21 Sep 2016 11:22:17 +0000
Message-ID: <18803.c248582842@nixpkgs.nixlore.dev>
In-Reply-To: <18803@nixpkgs.nixlore.dev>
References: <18803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18803#issuecomment-248582842
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch for positive effects, please read https://github.com/NixOS/nixpkgs/issues/18767

Note that you need to know argument fields options if you want to write NixOS modules. This change doesn't change this fact. And you still need understand `mkIf cfg.enable`, regardless.

We should make NixOS easier. Whole Nix language is designed on the fact it's a simple DSL for anyone to understand.

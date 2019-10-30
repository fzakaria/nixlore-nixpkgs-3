From: "azuzunaga" <azuzunaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github: clarify things done re: sandboxing
Date: Wed, 30 Oct 2019 17:11:44 +0000
Message-ID: <72201.rc340748653@nixpkgs.nixlore.dev>
In-Reply-To: <72201.rc340425986@nixpkgs.nixlore.dev>
References: <72201@nixpkgs.nixlore.dev> <72201.rc340425986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72201#discussion_r340748653
X-GitHub-Login: azuzunaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -7,6 +7,7 @@
> 
>  - [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)

Thanks @jonringer! I think I like your suggestion better, it is more terse but conveys the same information. New changes are up.

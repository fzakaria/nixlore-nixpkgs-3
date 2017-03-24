From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide options for storing secrets outside the Nix store
Date: Fri, 24 Mar 2017 14:38:19 +0000
Message-ID: <24288.c289040557@nixpkgs.nixlore.dev>
In-Reply-To: <24288@nixpkgs.nixlore.dev>
References: <24288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24288#issuecomment-289040557
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  any plan for preventing future changes adding secrets to the Nix store, beyond eternal vigilance?

@jml we could add something to the [PULL_REQUEST_TEMPLATE.md](https://github.com/NixOS/nixpkgs/blob/master/.github/PULL_REQUEST_TEMPLATE.md) instructing contributors to use `passwordFile` instead of `password` options.

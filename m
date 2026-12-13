From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] t3code: 0.1.8 -> 0.1.17
Date: Sun, 13 Dec 2026 12:43:06 +0000
Message-ID: <589125.rc4904027089@nixpkgs.nixlore.dev>
In-Reply-To: <589125.patch.1776d7986f6e@nixpkgs.nixlore.dev>
References: <589125@nixpkgs.nixlore.dev> <589125.patch.1776d7986f6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589125#discussion_r4904027089
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213124306.7_Op0NSYTEvExMd_67cKVyv2zixHPId4GadpMrJS1K8@z>

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix

optional suggestion: while you're at it, can you add antigravity package to runtimePackages?
```suggestion
    lib.optionals enableAntigravity [ antigravity-cli ]
```
also, thanks for your work so far!

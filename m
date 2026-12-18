From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.bgutil-ytdlp-pot-provider: adopt, add deno support
Date: Fri, 18 Dec 2026 17:44:16 +0000
Message-ID: <603427.rc4981116176@nixpkgs.nixlore.dev>
In-Reply-To: <603427.patch.75258d269dcf@nixpkgs.nixlore.dev>
References: <603427@nixpkgs.nixlore.dev> <603427.patch.75258d269dcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603427#discussion_r4981116176
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218174416.vtF6mAwncqENoJiZK0JX97Rk6h59Dp7-uBrV2DOxpcc@z>

> diff --git a/pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix b/pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix

nit, we can also drop `npmDepsFetcherVersion = 3;` here, `fetchNpmDeps` ignores it and v3 doesn't exist (see #548225)

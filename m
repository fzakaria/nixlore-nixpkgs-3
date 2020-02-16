From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: 8.1p1 -> 8.2p1
Date: Sun, 16 Feb 2020 21:41:34 +0000
Message-ID: <80196.rc379935684@nixpkgs.nixlore.dev>
In-Reply-To: <80196.patch.7a36038dfa49@nixpkgs.nixlore.dev>
References: <80196@nixpkgs.nixlore.dev> <80196.patch.7a36038dfa49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80196#discussion_r379935684
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -2,8 +2,10 @@
>  , etcDir ? null
>  , hpnSupport ? false

This flag can be removed.

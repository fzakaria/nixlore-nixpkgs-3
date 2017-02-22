From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Wed, 22 Feb 2017 20:58:57 +0000
Message-ID: <22764.rc102570766@nixpkgs.nixlore.dev>
In-Reply-To: <22764.patch.adaeaaea6873@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev> <22764.patch.adaeaaea6873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#discussion_r102570766
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/default.nix b/lib/tests/modules/default.nix
> @@ -1,4 +1,4 @@
> -{ lib ? import <nixpkgs/lib>, modules ? [] }:
> +{ lib ? import ../.., modules ? [] }:

Is there a reason why this used `<nixpkgs/lib>`?

From: "ajarara" <ajarara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] piwik is now matomo
Date: Thu, 01 Feb 2018 03:04:51 +0000
Message-ID: <34028.rc165249421@nixpkgs.nixlore.dev>
In-Reply-To: <34028.patch.885e762d471e@nixpkgs.nixlore.dev>
References: <34028@nixpkgs.nixlore.dev> <34028.patch.885e762d471e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34028#discussion_r165249421
X-GitHub-Login: ajarara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
> @@ -65,23 +72,27 @@ in {
>              (import ../web-servers/nginx/vhost-options.nix { inherit config lib; })

Ah, you implemented this. Impressive! Is the reason you opted for `recursiveUpdate` instead of attribute set merging to allow for overrides? Not clear on the difference.

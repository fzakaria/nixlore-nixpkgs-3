From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Drop unsupported go version 1.11
Date: Fri, 06 Sep 2019 10:19:00 +0000
Message-ID: <68195.rc321671142@nixpkgs.nixlore.dev>
In-Reply-To: <68195.patch.b0326145da96@nixpkgs.nixlore.dev>
References: <68195@nixpkgs.nixlore.dev> <68195.patch.b0326145da96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68195#discussion_r321671142
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mirrorbits/default.nix b/pkgs/servers/mirrorbits/default.nix
> @@ -44,5 +44,6 @@ buildGoPackage rec {
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ fpletz ];

cc @fpletz

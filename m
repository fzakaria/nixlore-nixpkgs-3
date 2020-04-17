From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unbreak Tensorflow Haskell bindings #2
Date: Fri, 17 Apr 2020 11:31:29 +0000
Message-ID: <85433.rc410163531@nixpkgs.nixlore.dev>
In-Reply-To: <85433.rc410112333@nixpkgs.nixlore.dev>
References: <85433@nixpkgs.nixlore.dev> <85433.rc410112333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85433#discussion_r410163531
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/proto-lens-0.5.1.0.patch b/pkgs/development/haskell-modules/patches/proto-lens-0.5.1.0.patch
> @@ -0,0 +1,23 @@
> +diff --git a/src/Data/ProtoLens/Encoding/Parser/Internal.hs b/src/Data/ProtoLens/Encoding/Parser/Internal.hs

Okay thanks.  In that case, let's keep it like it currently is.

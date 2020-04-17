From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unbreak Tensorflow Haskell bindings #2
Date: Fri, 17 Apr 2020 10:14:16 +0000
Message-ID: <85433.rc410129040@nixpkgs.nixlore.dev>
In-Reply-To: <85433.rc410112333@nixpkgs.nixlore.dev>
References: <85433@nixpkgs.nixlore.dev> <85433.rc410112333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85433#discussion_r410129040
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/proto-lens-0.5.1.0.patch b/pkgs/development/haskell-modules/patches/proto-lens-0.5.1.0.patch
> @@ -0,0 +1,23 @@
> +diff --git a/src/Data/ProtoLens/Encoding/Parser/Internal.hs b/src/Data/ProtoLens/Encoding/Parser/Internal.hs

No. I agree with you and I tried, but nothing applied cleanly.

From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sun, 31 Dec 2017 01:32:13 +0000
Message-ID: <26805.rc159132252@nixpkgs.nixlore.dev>
In-Reply-To: <26805.rc159116832@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.rc159116832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r159132252
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -179,68 +179,285 @@ genericBuild
> [...]
> +propagated-dep(h0, t0, A, B)
> +propagated-dep(h1, t1, B, C)
> +h0 + h1 in {-1, 0, 1}
> +h0 + t1 in {-1, 0, 1}
> +-------------------------------------- Transitive property
> +propagated-dep(mapOffset(h0, t0, h1),
> +               mapOffset(h0, t0, t1),
> +               A, C)</programlisting>

haha hell no there are isn't. Know of any off hand?

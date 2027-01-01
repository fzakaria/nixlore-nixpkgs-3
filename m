From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartcrop: fix version
Date: Fri, 01 Jan 2027 00:35:40 +0000
Message-ID: <609949.rc5113792511@nixpkgs.nixlore.dev>
In-Reply-To: <609949.rc5113117291@nixpkgs.nixlore.dev>
References: <609949@nixpkgs.nixlore.dev> <609949.rc5113117291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609949#discussion_r5113792511
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartcrop/package.nix b/pkgs/by-name/sm/smartcrop/package.nix
> @@ -6,7 +6,7 @@
>  
>  buildGoModule {
>    pname = "smartcrop";
> -  version = "unstable-2023-03-16";

> I'm not changing the version, i just added the missing prefix to fix the schema

Yep, we're not changing `src` here in any way. + The pinned rev is much more recent than the latest tag. Pinning an unstable rev is not an unusual thing to do when upstream is still active but there hasn't been a release in a long time.

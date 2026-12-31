From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartcrop: fix version
Date: Thu, 31 Dec 2026 22:24:09 +0000
Message-ID: <609949.rc5113181001@nixpkgs.nixlore.dev>
In-Reply-To: <609949.rc5113117291@nixpkgs.nixlore.dev>
References: <609949@nixpkgs.nixlore.dev> <609949.rc5113117291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609949#discussion_r5113181001
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartcrop/package.nix b/pkgs/by-name/sm/smartcrop/package.nix
> @@ -6,7 +6,7 @@
>  
>  buildGoModule {
>    pname = "smartcrop";
> -  version = "unstable-2023-03-16";

Why you're choosing an unstable version, if you could choose a stable tag?  You aren't answering my question.

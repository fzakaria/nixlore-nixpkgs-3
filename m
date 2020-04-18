From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ldc: 1.17.0 -> 1.20.1
Date: Sat, 18 Apr 2020 14:00:56 +0000
Message-ID: <85488.rc410701729@nixpkgs.nixlore.dev>
In-Reply-To: <85488.patch.0b23e4e5b7a0@nixpkgs.nixlore.dev>
References: <85488@nixpkgs.nixlore.dev> <85488.patch.0b23e4e5b7a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85488#discussion_r410701729
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ldc/generic.nix b/pkgs/development/compilers/ldc/generic.nix
> @@ -0,0 +1,164 @@
> +{ bootstrapVersion ? false

bootstrapVersion can be removed now.
This makes this derivation much more streamlined as many optionals can be inlined and some can be removed completely.

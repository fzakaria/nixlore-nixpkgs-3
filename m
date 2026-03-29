From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gh-pr-todo: init at 0.4.0
Date: Sun, 29 Mar 2026 20:31:49 +0000
Message-ID: <504436.rc3006734463@nixpkgs.nixlore.dev>
In-Reply-To: <504436.patch.b30065a1b8a3@nixpkgs.nixlore.dev>
References: <504436@nixpkgs.nixlore.dev> <504436.patch.b30065a1b8a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504436#discussion_r3006734463
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260329203149.LQotvVNOWKD3dQynjFRtjVtLOprtbmIAQt44pBX9jHc@z>

> diff --git a/pkgs/by-name/gh/gh-pr-todo/package.nix b/pkgs/by-name/gh/gh-pr-todo/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  buildGoModule,

```suggestion
  buildGoModule,
  fetchFromGitHub,
  lib,
  nix-update-script,
```

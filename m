From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitscope: init at 2017-12-28
Date: Sat, 30 Dec 2017 10:46:27 +0000
Message-ID: <33148.rc159120684@nixpkgs.nixlore.dev>
In-Reply-To: <33148.patch.14018b384e96@nixpkgs.nixlore.dev>
References: <33148@nixpkgs.nixlore.dev> <33148.patch.14018b384e96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33148#discussion_r159120684
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/bitscope/common.nix b/pkgs/applications/science/electronics/bitscope/common.nix
> @@ -0,0 +1,68 @@
> +{
> +  atk,
> +  buildFHSUserEnv,
> +  cairo,
> +  dpkg,
> +  fetchurl,
> +  gdk_pixbuf,
> +  glib,

One more nitpick! These parameters are commonly written in nixpkgs with comma-first style:

```
{ atk
, buildFHSUserEnv
, cairo
...
```

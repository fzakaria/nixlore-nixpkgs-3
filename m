From: "zakkor" <zakkor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upwork: init at 5.3.3-883
Date: Thu, 16 Apr 2020 20:03:30 +0000
Message-ID: <85396.rc409816199@nixpkgs.nixlore.dev>
In-Reply-To: <85396.rc409801074@nixpkgs.nixlore.dev>
References: <85396@nixpkgs.nixlore.dev> <85396.rc409801074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85396#discussion_r409816199
X-GitHub-Login: zakkor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/upwork/default.nix b/pkgs/applications/misc/upwork/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  };
> +
> +  dontWrapGApps = true;
> +
> +  nativeBuildInputs = [ 
> +    dpkg
> +    wrapGAppsHook
> +    autoPatchelfHook

As far as I can tell it doesn't work without doing patchelf

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screengrab: init at 2016-02-24
Date: Fri, 14 Oct 2016 23:43:30 +0000
Message-ID: <19561.rc83518150@nixpkgs.nixlore.dev>
In-Reply-To: <19561.patch.8d320dbc84ab@nixpkgs.nixlore.dev>
References: <19561@nixpkgs.nixlore.dev> <19561.patch.8d320dbc84ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19561#discussion_r83518150
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/optional/screengrab/default.nix b/pkgs/desktops/lxqt/optional/screengrab/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    xorg.libXdmcp    
> +  ];
> +
> +  patches = [
> +    # patches from debian
> +    ./disable-uploads.patch
> +    ./disable-cli-upload-option.patch
> +    ./core-cli-upload-option.patch

What is the reasoning behind disabling the upload functionality?

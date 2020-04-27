From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-oss: init at 1.44.2
Date: Mon, 27 Apr 2020 17:37:57 +0000
Message-ID: <86122.rc416014283@nixpkgs.nixlore.dev>
In-Reply-To: <86122.rc415974000@nixpkgs.nixlore.dev>
References: <86122@nixpkgs.nixlore.dev> <86122.rc415974000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86122#discussion_r416014283
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22480,6 +22480,10 @@ in
>  
>    vscodium = callPackage ../applications/editors/vscode/vscodium.nix { };
>  
> +  vscode-oss = callPackage ../applications/editors/vscode-oss {
> +    electron = electron_7;

Original target was set to electron `7.1.11`, while it probably works with 8, I did want to provide most compatible build.

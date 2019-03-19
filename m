From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olive-editor: init at 0.0.1
Date: Tue, 19 Mar 2019 21:07:38 +0000
Message-ID: <57867.rc267097754@nixpkgs.nixlore.dev>
In-Reply-To: <57867.rc267076654@nixpkgs.nixlore.dev>
References: <57867@nixpkgs.nixlore.dev> <57867.rc267076654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57867#discussion_r267097754
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4644,6 +4644,8 @@ in
>  
>    ola = callPackage ../applications/misc/ola { };
>  
> +  olive-editor = callPackage ../applications/video/olive-editor { };

Makes sense.

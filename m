From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unityhub: init at 2.2.2
Date: Tue, 30 Jul 2019 23:05:46 +0000
Message-ID: <65391.rc308980212@nixpkgs.nixlore.dev>
In-Reply-To: <65391.rc308979921@nixpkgs.nixlore.dev>
References: <65391@nixpkgs.nixlore.dev> <65391.rc308979921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65391#discussion_r308980212
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/unity3d/base.nix b/pkgs/development/tools/unity3d/base.nix
> @@ -0,0 +1,150 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper file getopt ];
> +
> +  src = source;
> +
> +  outputs = [ "out" ];
> +
> +  sourceRoot = ".";

Oh, I see you just took the old file. But I guess it can't hurt if you make it a bit nicer :)

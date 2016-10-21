From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Fri, 21 Oct 2016 20:09:58 +0000
Message-ID: <16540.rc84536255@nixpkgs.nixlore.dev>
In-Reply-To: <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r84536255
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/platform.nix b/pkgs/development/tools/xcbuild/platform.nix
> @@ -0,0 +1,578 @@
> [...]
> +        DefaultBuildProperties = {
> +            FULL_PRODUCT_NAME = "$(EXECUTABLE_NAME)";
> +            MACH_O_TYPE = "mh_dylib";
> +            REZ_EXECUTABLE = "YES";
> +            EXECUTABLE_SUFFIX = ".$(EXECUTABLE_EXTENSION)";
> +            EXECUTABLE_EXTENSION = "dylib";
> +            PUBLIC_HEADERS_FOLDER_PATH = "/usr/local/include";
> +            PRIVATE_HEADERS_FOLDER_PATH = "/usr/local/include";

Whoopsie!

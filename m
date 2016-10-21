From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Fri, 21 Oct 2016 20:05:46 +0000
Message-ID: <16540.rc84535727@nixpkgs.nixlore.dev>
In-Reply-To: <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r84535727
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/developer.nix b/pkgs/development/tools/xcbuild/developer.nix
> @@ -0,0 +1,134 @@
> [...]
> +
> +  Lex = {
> +    Identifier = "com.apple.compilers.lex";
> +    Type = "Tool";
> +    Name = "Lex";
> +    Class = "PBXCompilerSpecificationLex";
> +    Description = "Lex Scanner Generator";
> +    ExecPath = "echo ${flex}/bin/flex";

That `echo` seems undesirable 😄

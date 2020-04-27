From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-oss: init at 1.44.2
Date: Mon, 27 Apr 2020 16:39:48 +0000
Message-ID: <86122.rc415971493@nixpkgs.nixlore.dev>
In-Reply-To: <86122.r401130076@nixpkgs.nixlore.dev>
References: <86122@nixpkgs.nixlore.dev> <86122.r401130076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86122#discussion_r415971493
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode-oss/default.nix b/pkgs/applications/editors/vscode-oss/default.nix
> @@ -0,0 +1,214 @@
> [...]
> +      Open source source code editor developed by Microsoft for Windows,
> +      Linux and macOS. It includes support for debugging, embedded Git
> +      control, syntax highlighting, intelligent code completion, snippets,
> +      and code refactoring. It is also customizable, so users can change the
> +      editor's theme, keyboard shortcuts, and preferences
> +    '';
> +    homepage = https://code.visualstudio.com/;
> +    downloadPage = https://code.visualstudio.com/Updates;

URL should be in quotes (as per RFC45)

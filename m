From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-oss: init at 1.44.2
Date: Thu, 07 May 2020 05:32:07 +0000
Message-ID: <86122.rc421248709@nixpkgs.nixlore.dev>
In-Reply-To: <86122.rc415977011@nixpkgs.nixlore.dev>
References: <86122@nixpkgs.nixlore.dev> <86122.rc415977011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86122#discussion_r421248709
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode-oss/default.nix b/pkgs/applications/editors/vscode-oss/default.nix
> @@ -0,0 +1,214 @@
> [...]
> +    mimeType = "x-scheme-handler/vscode;";
> +    extraEntries = ''
> +      NoDisplay=true
> +      Keywords=vscode;
> +    '';
> +  };
> +
> +  electronWrapper = writeScript "electron" ''

Ok, let's keep it with custom script.

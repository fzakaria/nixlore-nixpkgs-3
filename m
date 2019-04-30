From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-audit: init at 1.7.0
Date: Tue, 30 Apr 2019 22:46:54 +0000
Message-ID: <60519.rc279964639@nixpkgs.nixlore.dev>
In-Reply-To: <60519.patch.d74e02bd801f@nixpkgs.nixlore.dev>
References: <60519@nixpkgs.nixlore.dev> <60519.patch.d74e02bd801f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60519#discussion_r279964639
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ssh-audit/default.nix b/pkgs/tools/security/ssh-audit/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +      scripts=['scripts/ssh-audit'],
> +      url='${meta.homepage}',
> +      version='${version}',
> +    )
> +  '';
> +
> +  meta = {
> +    description = "tool for ssh server auditing";

> Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package — just describe what it does.

Please capitalise the first character.

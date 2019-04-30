From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-audit: init at 1.7.0
Date: Tue, 30 Apr 2019 22:43:20 +0000
Message-ID: <60519.rc279963773@nixpkgs.nixlore.dev>
In-Reply-To: <60519.patch.d74e02bd801f@nixpkgs.nixlore.dev>
References: <60519@nixpkgs.nixlore.dev> <60519.patch.d74e02bd801f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60519#discussion_r279963773
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ssh-audit/default.nix b/pkgs/tools/security/ssh-audit/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +      url='${meta.homepage}',
> +      version='${version}',
> +    )
> +  '';
> +
> +  meta = {
> +    description = "tool for ssh server auditing";
> +    homepage = "https://github.com/arthepsy/ssh-audit";

Quoting not required

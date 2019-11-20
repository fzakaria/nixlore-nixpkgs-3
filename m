From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zplugin:init at 2.3
Date: Wed, 20 Nov 2019 00:51:53 +0000
Message-ID: <73764.rc348244207@nixpkgs.nixlore.dev>
In-Reply-To: <73764.rc348179017@nixpkgs.nixlore.dev>
References: <73764@nixpkgs.nixlore.dev> <73764.rc348179017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73764#discussion_r348244207
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zplugin/default.nix b/pkgs/shells/zsh/zplugin/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +  #TODO:doc output
> +  
> +  meta = with lib; {
> +    license = licenses.mit;
> +    homepage = "https://github.com/zdharma/zplugin";
> +    description = "Flexible zsh plugin manager";
> +    license = licenses.mit;

Wait I'm not listed among the mantainers,can I add myself?

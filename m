From: "tensor5" <tensor5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rudof: init at 0.3.56
Date: Fri, 25 Sep 2026 20:49:18 +0000
Message-ID: <566247.rc4108512253@nixpkgs.nixlore.dev>
In-Reply-To: <566247.rc4107972167@nixpkgs.nixlore.dev>
References: <566247@nixpkgs.nixlore.dev> <566247.rc4107972167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566247#discussion_r4108512253
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260925204918.jBYmx6DyCGaHQen4K5wQTXJ0HrUvRNRFX2Q9Xt96YWE@z>

> diff --git a/pkgs/by-name/ru/rudof/package.nix b/pkgs/by-name/ru/rudof/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  postInstall = ''
> +    installShellCompletion --cmd rudof \
> +      --bash <($out/bin/rudof completion bash) \
> +      --fish <($out/bin/rudof completion fish) \
> +      --nushell <($out/bin/rudof completion nushell) \
> +      --zsh <($out/bin/rudof completion zsh)
> +  '';

Interesting, thank you.

From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshoogr init at 0.9.26
Date: Thu, 10 Oct 2019 09:07:29 +0000
Message-ID: <70888.rc333408626@nixpkgs.nixlore.dev>
In-Reply-To: <70888.patch.39ddaf9fa32e@nixpkgs.nixlore.dev>
References: <70888@nixpkgs.nixlore.dev> <70888.patch.39ddaf9fa32e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70888#discussion_r333408626
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/sshoogr/default.nix b/pkgs/tools/networking/sshoogr/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    '';
> +    longDescription = ''
> +      The sshoogr (pronounced [ʃʊgə]) is a Groovy-based DSL library for working
> +      with remote servers through SSH. The DSL allows: connecting, executing 
> +      remote commands, copying files and directories, creating tunnels in a 
> +      simple and concise way.
> +    '';
> +    homepage = https://github.com/aestasit/sshoogr;

Please use quotes for homepage if possible.

From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] sapmachine: init at 13.0.1
Date: Mon, 18 Nov 2019 22:23:28 +0000
Message-ID: <72385.rc347641289@nixpkgs.nixlore.dev>
In-Reply-To: <72385.patch.7c6c457be23b@nixpkgs.nixlore.dev>
References: <72385@nixpkgs.nixlore.dev> <72385.patch.7c6c457be23b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72385#discussion_r347641289
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sapmachine/default.nix b/pkgs/development/compilers/sapmachine/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +      for SAP customers and partners who wish to
> +      use OpenJDK to run their applications.
> +    '';
> +    maintainers = with maintainers; [ choas ];
> +    platforms = [ "x86_64-linux" "x86_64-darwin" ];
> +  };
> +};
> +in jdk

```suggestion
```

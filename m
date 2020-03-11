From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoxide: init at 0.2.0
Date: Wed, 11 Mar 2020 16:05:30 +0000
Message-ID: <82282.rc391084328@nixpkgs.nixlore.dev>
In-Reply-To: <82282.patch.a816a0a84cc0@nixpkgs.nixlore.dev>
References: <82282@nixpkgs.nixlore.dev> <82282.patch.a816a0a84cc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82282#discussion_r391084328
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zoxide/default.nix b/pkgs/tools/misc/zoxide/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "ajeetdsouza";
> +    repo = "zoxide";
> +    rev = "v${version}";
> +    sha256 = "0s0zrkn48rgsf2fqpgsl0kix4l6w7k7pwssvdja6y3a4c097qmnm";
> +  };
> +
> +  buildInputs = [
> +    # Example Run-time Additional Dependencies

```suggestion
```

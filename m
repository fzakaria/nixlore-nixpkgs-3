From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototool: init at 1.8.0
Date: Sun, 30 Jun 2019 17:05:17 +0000
Message-ID: <63887.rc298842008@nixpkgs.nixlore.dev>
In-Reply-To: <63887.patch.3c837e213a5c@nixpkgs.nixlore.dev>
References: <63887@nixpkgs.nixlore.dev> <63887.patch.3c837e213a5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63887#discussion_r298842008
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/prototool/default.nix b/pkgs/development/tools/prototool/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  subPackages = [ "cmd/prototool" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/uber/prototool";
> +    description = "Your Swiss Army Knife for Protocol Buffers";
> +    maintainers = [ maintainers.marsam ];
> +    license = licenses.mit;
> +    platforms = platforms.unix;

```suggestion
```

buildGoModule already set up the platforms.

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-build-uncached: init at 0.1.1
Date: Mon, 11 May 2020 07:23:00 +0000
Message-ID: <87575.rc422834105@nixpkgs.nixlore.dev>
In-Reply-To: <87575.patch.021662cf1357@nixpkgs.nixlore.dev>
References: <87575@nixpkgs.nixlore.dev> <87575.patch.021662cf1357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87575#discussion_r422834105
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/nix-build-uncached/default.nix b/pkgs/development/tools/misc/nix-build-uncached/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +      --prefix PATH ":" ${lib.makeBinPath [ nix ]}
> +  '';
> +
> +  meta = with lib; {
> +    description = "A CI friendly wrapper around nix-build";
> +    license = licenses.mit;
> +    homepage = "https://github.com/Mic92/nix-build-uncached";
> +    maintainers = [ maintainers.Mic92 ];

```suggestion
    maintainers = [ maintainers.mic92 ];
```

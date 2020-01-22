From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] h: init at 1.0.0
Date: Wed, 22 Jan 2020 09:09:19 +0000
Message-ID: <78017.rc369439932@nixpkgs.nixlore.dev>
In-Reply-To: <78017.patch.6729a0910550@nixpkgs.nixlore.dev>
References: <78017@nixpkgs.nixlore.dev> <78017.patch.6729a0910550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78017#discussion_r369439932
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/h/default.nix b/pkgs/tools/misc/h/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    cp up $out/bin/up
> +  '';
> +
> +  meta = {
> +    description = "faster shell navigation of projects";
> +    homepage = "https://github.com/zimbatm/h";
> +    license = stdenv.lib.licenses.mit;
> +    maintainers = [ stdenv.lib.maintainers.zimbatm ];

```suggestion
    maintainers = [ maintainers.zimbatm ];
```

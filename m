From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Wed, 21 Oct 2020 13:30:44 +0000
Message-ID: <85810.rc509283971@nixpkgs.nixlore.dev>
In-Reply-To: <85810.patch.0618565e6ff1@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.patch.0618565e6ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r509283971
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wasm/default.nix b/pkgs/development/python-modules/wasm/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "wasm" ];
> +
> +  meta = with lib; {
> +    description = "WebAssembly decoder and disassembler";
> +    homepage = "https://github.com/athre0z/wasm";
> +    license = licenses.mit;

```suggestion
    changelog = "https://github.com/athre0z/wasm/blob/master/CHANGELOG.md";
    license = licenses.mit;
```

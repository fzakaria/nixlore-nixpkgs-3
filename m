From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cssmodules-language-server: init at 1.5.2
Date: Tue, 30 Dec 2025 00:12:52 +0000
Message-ID: <464012.rc2651974207@nixpkgs.nixlore.dev>
In-Reply-To: <464012.patch.22fb60855f06@nixpkgs.nixlore.dev>
References: <464012@nixpkgs.nixlore.dev> <464012.patch.22fb60855f06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464012#discussion_r2651974207
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251230001252.EcZWlW5s83ma0VF3D0S7KV72H5y4NkLr7LRBkqnHUyw@z>

> diff --git a/pkgs/by-name/cs/cssmodules-language-server/package.nix b/pkgs/by-name/cs/cssmodules-language-server/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +in
> +buildNpmPackage (finalAttrs: {
> +  pname = name;
> +  version = "1.5.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "antonk52";
> +    repo = name;

- #277994
```suggestion
    repo = "cssmodules-language-server";
```

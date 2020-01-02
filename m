From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corerad: init at v0.1.4
Date: Thu, 02 Jan 2020 14:41:04 +0000
Message-ID: <76825.rc362495328@nixpkgs.nixlore.dev>
In-Reply-To: <76825.patch.0fe232bb7e8b@nixpkgs.nixlore.dev>
References: <76825@nixpkgs.nixlore.dev> <76825.patch.0fe232bb7e8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76825#discussion_r362495328
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/corerad/default.nix b/pkgs/tools/networking/corerad/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mdlayher";
> +    repo = "corerad";
> +    rev = "v${version}";
> +    sha256 = "02zx8h298x4c5zgj25l8l9m8a2ygj2bafvzh7hj7c6qifir7pamb";
> +  };
> +
> +  modSha256 = "036b0cqj9ssmcjdvrxvibzchdc3cyxbj868fyv5z81b53xlqn3np";

```suggestion
  modSha256 = "0cfjsiiiff0k1v5j837s4jbp02snqrmv08grm69b3wjhr4145886";
```

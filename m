From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gripgen: init at 0.8
Date: Thu, 07 Nov 2019 09:53:59 +0000
Message-ID: <72893.rc343561718@nixpkgs.nixlore.dev>
In-Reply-To: <72893.patch.125615b37886@nixpkgs.nixlore.dev>
References: <72893@nixpkgs.nixlore.dev> <72893.patch.125615b37886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72893#discussion_r343561718
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gripgen/default.nix b/pkgs/tools/text/gripgen/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "gripgen";
> +  version = "0.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "sc0ty";
> +    repo = "grip";
> +    rev = "v${version}";
> +    sha256 = "sha256:0bkqarylgzhis6fpj48qbifcd6a26cgnq8784hgnm707rq9kb0rx";

```suggestion
    sha256 = "0bkqarylgzhis6fpj48qbifcd6a26cgnq8784hgnm707rq9kb0rx";
```

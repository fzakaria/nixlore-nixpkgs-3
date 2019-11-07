From: "Azulinho" <Azulinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gripgen: init at 0.8
Date: Thu, 07 Nov 2019 13:10:24 +0000
Message-ID: <72893.rc343640520@nixpkgs.nixlore.dev>
In-Reply-To: <72893.rc343561718@nixpkgs.nixlore.dev>
References: <72893@nixpkgs.nixlore.dev> <72893.rc343561718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72893#discussion_r343640520
X-GitHub-Login: Azulinho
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

done in https://github.com/NixOS/nixpkgs/commit/125615b3788616e9ebfcc62d28a2511496ac639b

From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flamegraph: 2017-07-01 -> 2019-02-16
Date: Tue, 15 Oct 2019 22:18:02 +0000
Message-ID: <70876.rc335202717@nixpkgs.nixlore.dev>
In-Reply-To: <70876.patch.dd8f3cd0d5d3@nixpkgs.nixlore.dev>
References: <70876@nixpkgs.nixlore.dev> <70876.patch.dd8f3cd0d5d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70876#discussion_r335202717
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/flamegraph/default.nix b/pkgs/development/tools/flamegraph/default.nix
> @@ -1,13 +1,13 @@
> [...]
>  
>  stdenv.mkDerivation {
> -  name = "FlameGraph-2017-07-01";
> +  name = "FlameGraph-2019-02-16";
>  
>    src = fetchFromGitHub {
>      owner = "brendangregg";
>      repo = "FlameGraph";

```suggestion
    repo = pname;
```

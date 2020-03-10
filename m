From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinxcontrib-katex: init at 0.5.1
Date: Tue, 10 Mar 2020 17:08:50 +0000
Message-ID: <74345.rc390473497@nixpkgs.nixlore.dev>
In-Reply-To: <74345.patch.29edca679197@nixpkgs.nixlore.dev>
References: <74345@nixpkgs.nixlore.dev> <74345.patch.29edca679197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74345#discussion_r390473497
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-katex/default.nix b/pkgs/development/python-modules/sphinxcontrib-katex/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  propagatedBuildInputs = [ sphinx ];
> +
> +  # There are no unit tests
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Sphinx extension using KaTeX to render math in HTML";
> +    homepage = https://github.com/hagenw/sphinxcontrib-katex;

```suggestion
    homepage = "https://github.com/hagenw/sphinxcontrib-katex";
```

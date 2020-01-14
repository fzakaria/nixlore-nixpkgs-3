From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prospector: init and 1.2.0 + dependencies
Date: Tue, 14 Jan 2020 23:56:50 +0000
Message-ID: <77424.rc366634645@nixpkgs.nixlore.dev>
In-Reply-To: <77424.patch.dd477091d736@nixpkgs.nixlore.dev>
References: <77424@nixpkgs.nixlore.dev> <77424.patch.dd477091d736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77424#discussion_r366634645
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/prospector/default.nix b/pkgs/development/tools/prospector/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    setoptconf
> +  ];
> +
> +  meta = {
> +    description = "Tool to analyse Python code and output information about errors, potential problems, convention violations and complexity";
> +    homepage = "https://github.com/PyCQA/prospector";
> +    license = lib.licenses.gpl2;
> +    maintainers = with lib.maintainers; [

```suggestion
    maintainers = with maintainers; [
```

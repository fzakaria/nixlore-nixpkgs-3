From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prospector: init and 1.2.0 + dependencies
Date: Tue, 14 Jan 2020 23:56:37 +0000
Message-ID: <77424.rc366634579@nixpkgs.nixlore.dev>
In-Reply-To: <77424.patch.dd477091d736@nixpkgs.nixlore.dev>
References: <77424@nixpkgs.nixlore.dev> <77424.patch.dd477091d736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77424#discussion_r366634579
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/prospector/default.nix b/pkgs/development/tools/prospector/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    pylint-django
> +    pylint-flask
> +    pyyaml
> +    requirements-detector
> +    setoptconf
> +  ];
> +
> +  meta = {

personal preference, also consistent with some of the other files
```suggestion
  meta = with lib; {
```

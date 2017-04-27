From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rtv: 1.14.1 -> 1.15.1
Date: Thu, 27 Apr 2017 06:35:53 +0000
Message-ID: <25207.rc113624001@nixpkgs.nixlore.dev>
In-Reply-To: <25207.patch.c7975509573a@nixpkgs.nixlore.dev>
References: <25207@nixpkgs.nixlore.dev> <25207.patch.c7975509573a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25207#discussion_r113624001
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-httpbin/default.nix b/pkgs/development/python-modules/pytest-httpbin/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  propagatedBuildInputs = [];
> +
> +  # Tests in neither the archive nor the repo
> +  doCheck = false;
> +
> +  meta = {
> +    description = "py.test plugin to store test expectations and mark tests based on them";
> +    homepage = https://github.com/gsnedders/pytest-expect;

wrong copy'n'paste

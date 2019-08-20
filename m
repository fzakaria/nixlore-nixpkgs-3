From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sampler: init at 1.0.3
Date: Tue, 20 Aug 2019 12:10:56 +0000
Message-ID: <67036.rc315653046@nixpkgs.nixlore.dev>
In-Reply-To: <67036.patch.1104a9724efe@nixpkgs.nixlore.dev>
References: <67036@nixpkgs.nixlore.dev> <67036.patch.1104a9724efe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67036#discussion_r315653046
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sampler/default.nix b/pkgs/applications/misc/sampler/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, buildGoModule, fetchFromGitHub, alsaLib }:
> +
> +buildGoModule rec {
> +  pname = "sampler";
> +  version = "v1.0.3";

```suggestion
  version = "1.0.3";
```

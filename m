From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Tue, 06 Aug 2019 08:53:59 +0000
Message-ID: <65724.rc310951836@nixpkgs.nixlore.dev>
In-Reply-To: <65724.rc310668434@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev> <65724.rc310668434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#discussion_r310951836
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    pythonPackages.setuptools
> +  ];
> +  buildInputs = [
> +    openssl
> +    sqlite
> +    nettle
> +    capnproto
> +    ensureNewerSourcesForZipFilesHook

:+1:

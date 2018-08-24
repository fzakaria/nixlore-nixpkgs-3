From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alibuild: init at 1.5.3
Date: Fri, 24 Aug 2018 00:41:26 +0000
Message-ID: <45467.rc212495303@nixpkgs.nixlore.dev>
In-Reply-To: <45467.patch.d895f47d689f@nixpkgs.nixlore.dev>
References: <45467@nixpkgs.nixlore.dev> <45467.patch.d895f47d689f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45467#discussion_r212495303
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/alibuild/default.nix b/pkgs/development/tools/build-managers/alibuild/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  propagatedBuildInputs = [
> +    python.pkgs.requests
> +    python.pkgs.argparse
> +    python.pkgs.pyyaml
> +  ];
> +
> +  patches = [
> +    ./fix-argparse.patch

If this patch is not a nix-specific problem, please report to upstream and add a comment linking to the report.

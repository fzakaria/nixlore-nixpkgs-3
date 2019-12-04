From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtspim: init at 722
Date: Wed, 04 Dec 2019 21:42:40 +0000
Message-ID: <74999.rc353998834@nixpkgs.nixlore.dev>
In-Reply-To: <74999.patch.9a2f52e0ef8b@nixpkgs.nixlore.dev>
References: <74999@nixpkgs.nixlore.dev> <74999.patch.9a2f52e0ef8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74999#discussion_r353998834
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/spim/default.nix b/pkgs/applications/virtualization/spim/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  sourceRoot = "code-r${version}/QtSpim";
> +
> +  nativeBuildInputs = [ bison flex qmake ];
> +
> +  buildInputs = [ qtbase qttools ];
> +
> +  # Remove build artefacts from the repo

```suggestion
  # Remove build artifacts from the repo
```

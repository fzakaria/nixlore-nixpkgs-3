From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] Vacation PR: multi-paged, styled, searchable docs with wrapper tooling and epubs for NixOS and Nixpkgs
Date: Tue, 10 Sep 2019 02:15:07 +0000
Message-ID: <68020.rc322526635@nixpkgs.nixlore.dev>
In-Reply-To: <68020.patch.a154cf6c3217@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev> <68020.patch.a154cf6c3217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020#discussion_r322526635
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nix-doc-tools/default.nix b/pkgs/tools/misc/nix-doc-tools/default.nix
> @@ -16,6 +17,14 @@ let
>      paths = [ doclib.standard-tools ] ++ generated-files;
>    };
>  
> +  # a `docs-generate` command special for a nix-shell, since it
> +  # uses `nix-build` instead of hard-coding a path.

What does this mean? Where does it use `nix-build`?

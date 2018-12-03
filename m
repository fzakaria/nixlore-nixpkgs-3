From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyre: 0.0.17 -> 0.0.18
Date: Mon, 03 Dec 2018 07:53:33 +0000
Message-ID: <51424.rc238168703@nixpkgs.nixlore.dev>
In-Reply-To: <51424.patch.3d444cfd8e0a@nixpkgs.nixlore.dev>
References: <51424@nixpkgs.nixlore.dev> <51424.patch.3d444cfd8e0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51424#discussion_r238168703
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pyre/default.nix b/pkgs/development/tools/pyre/default.nix
> @@ -3,12 +3,12 @@
>  let
>    # Manually set version - the setup script requires
>    # hg and git + keeping the .git directory around.
> -  pyre-version = "0.0.17";  # also change typeshed revision below with $pyre-src/.typeshed-version
> +  pyre-version = "0.0.18";  # also change typeshed revision below with $pyre-src/.typeshed-version

Did you read the comment?

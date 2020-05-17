From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Sun, 17 May 2020 17:03:33 +0000
Message-ID: <75435.rc426282859@nixpkgs.nixlore.dev>
In-Reply-To: <75435.patch.131a28e9f2e5@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev> <75435.patch.131a28e9f2e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#discussion_r426282859
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fprintd/default.nix b/pkgs/tools/security/fprintd/default.nix
> @@ -1,42 +1,70 @@
> [...]
> -      url = "https://gitlab.freedesktop.org/libfprint/fprintd/merge_requests/16.patch";
> -      sha256 = "1y39zsmxjll9hip8464qwhq5qg06c13pnafyafgxdph75lvhdll7";
> +      url = "https://gitlab.freedesktop.org/libfprint/fprintd/-/merge_requests/50.patch";
> +      sha256 = "1wqkk7bqig0fhjbq1487kxkh7yc9356qjsac1x27pzgakbayxpyy";
>      })
>    ];
>  
> +  pythonPath = with python37Packages; [

Is Python 3.7 specifically needed or any Python 3 version will work? Either use `python3.pkgs` or add a comment.

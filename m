From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechatScripts.weechat-matrix: unstable-2019-11-10 -> unstable-2020-01-21
Date: Mon, 10 Feb 2020 08:50:04 +0000
Message-ID: <79669.rc376928083@nixpkgs.nixlore.dev>
In-Reply-To: <79669.patch.9c67bf116afb@nixpkgs.nixlore.dev>
References: <79669@nixpkgs.nixlore.dev> <79669.patch.9c67bf116afb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79669#discussion_r376928083
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matrix-nio/default.nix b/pkgs/development/python-modules/matrix-nio/default.nix
> @@ -45,6 +56,6 @@ buildPythonPackage rec {
>      description = "A Python Matrix client library, designed according to sans I/O principles";
>      homepage = "https://github.com/poljar/matrix-nio";
>      license = licenses.isc;
> -    maintainers = [ maintainers.tilpner ];
> +    maintainers = [ maintainers.tilpner maintainers.emily ];

```suggestion
    maintainers = with maintainers; [ tilpner emily ];
```

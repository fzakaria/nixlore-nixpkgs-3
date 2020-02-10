From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechatScripts.weechat-matrix: unstable-2019-11-10 -> unstable-2020-01-21
Date: Mon, 10 Feb 2020 08:49:19 +0000
Message-ID: <79669.rc376927775@nixpkgs.nixlore.dev>
In-Reply-To: <79669.patch.1268ee41fdd6@nixpkgs.nixlore.dev>
References: <79669@nixpkgs.nixlore.dev> <79669.patch.1268ee41fdd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79669#discussion_r376927775
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix
> @@ -53,6 +76,6 @@ in buildPythonPackage {
>      homepage = "https://github.com/poljar/weechat-matrix";
>      license = licenses.isc;
>      platforms = platforms.linux;
> -    maintainers = [ maintainers.tilpner ];
> +    maintainers = [ maintainers.tilpner maintainers.emily ];

```suggestion
    maintainers = with maintainers; [ tilpner emily ];
```

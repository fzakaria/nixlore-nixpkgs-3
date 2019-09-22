From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lefthook: init at 0.6.3
Date: Sun, 22 Sep 2019 16:28:51 +0000
Message-ID: <69233.rc326909144@nixpkgs.nixlore.dev>
In-Reply-To: <69233.patch.b8952db4cf0d@nixpkgs.nixlore.dev>
References: <69233@nixpkgs.nixlore.dev> <69233.patch.b8952db4cf0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69233#discussion_r326909144
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/version-control/lefthook/default.nix b/pkgs/development/tools/version-control/lefthook/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "01zvlw2yyxjg92d1qag1b42kc2kd68h4fmrv9y6ar7z0rw3p9a5d";
> +  };
> +
> +  modSha256 = "0mjhw778x40c2plmjlkiry4rwvr9xkz65b88a61j86liv2plbmq2";
> +
> +  meta = with stdenv.lib; {
> +    description = "Fast and powerful Git hooks manager for any type of projects";
> +    homepage = https://evilmartians.com/chronicles/lefthook-knock-your-teams-code-back-into-shape?utm_source=lefthook;

nitpick, I think it's better to point to the repository instead of a release post.
```suggestion
    homepage = "https://github.com/Arkweid/lefthook";
```

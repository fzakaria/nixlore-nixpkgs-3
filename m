From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powershell: 6.2.1 -> 6.2.2
Date: Fri, 26 Jul 2019 06:02:22 +0000
Message-ID: <65126.rc307598757@nixpkgs.nixlore.dev>
In-Reply-To: <65126.patch.ce8a9968c956@nixpkgs.nixlore.dev>
References: <65126@nixpkgs.nixlore.dev> <65126.patch.ce8a9968c956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65126#discussion_r307598757
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/powershell/default.nix b/pkgs/shells/powershell/default.nix
> @@ -5,7 +5,7 @@ let platformString = if stdenv.isDarwin then "osx"
>                       else if stdenv.isLinux then "linux"
>                       else throw "unsupported platform";
>      platformSha = if stdenv.isDarwin then "0w4dvkbi9jbybq7kvcgdccv8byp4ahlah45w2z8fwq961h3qnhg1"

```suggestion
     platformSha = if stdenv.isDarwin then "005ax54l7752lhrvlpsyn2yywr4zh58psc7sc1qv9p86d414pmkq"
```

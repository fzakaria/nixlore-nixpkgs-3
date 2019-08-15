From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtfutil: init at 0.19.1
Date: Thu, 15 Aug 2019 22:24:26 +0000
Message-ID: <66695.rc314522579@nixpkgs.nixlore.dev>
In-Reply-To: <66695.patch.3e406d8fb963@nixpkgs.nixlore.dev>
References: <66695@nixpkgs.nixlore.dev> <66695.patch.3e406d8fb963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66695#discussion_r314522579
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wtfutil/default.nix b/pkgs/tools/misc/wtfutil/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    make build -mod=vendor
> +    runHook postBuild
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "The personal information dashboard for your terminal.";
> +    homepage = https://wtfutil.com;
> +    license = licenses.mpl2;

```suggestion
    license = licenses.mpl20;
```

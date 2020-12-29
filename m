From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] timg: init at 2020-04-09, tiv: init at 2020-04-09
Date: Tue, 29 Dec 2020 04:48:50 +0000
Message-ID: <85697.rc549566746@nixpkgs.nixlore.dev>
In-Reply-To: <85697.patch.f55c65a08da7@nixpkgs.nixlore.dev>
References: <85697@nixpkgs.nixlore.dev> <85697.patch.f55c65a08da7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85697#discussion_r549566746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/timg/default.nix b/pkgs/tools/misc/timg/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    mkdir -p "$out/bin/"
> +    cp -a src/timg "$out/bin/timg"
> +  '';
> +
> +  meta = {
> +    license = licenses.gpl2;
> +    homepage = "https://github.com/hzeller/timg";
> +    description = "A viewer that uses 24-Bit color capabilities and 1x2 unicode character blocks to display images in the terminal.";

```suggestion
    description = "Viewer that uses 24-Bit color capabilities and 1x2 unicode character blocks to display images in the terminal";
```

From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitqlient: init at 1.1.0
Date: Mon, 04 May 2020 15:35:57 +0000
Message-ID: <86706.rc419527913@nixpkgs.nixlore.dev>
In-Reply-To: <86706.patch.f1836038d876@nixpkgs.nixlore.dev>
References: <86706@nixpkgs.nixlore.dev> <86706.patch.f1836038d876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86706#discussion_r419527913
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitqlient/default.nix b/pkgs/applications/version-management/gitqlient/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  postInstall = ''
> +    mv $out/homeless-shelter/GitQlient/bin $out/bin
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/francescmm/GitQlient";
> +    description = "GitQlient: Multi-platform Git client written with Qt";

```suggestion
    description = "Multi-platform Git client written with Qt";
```

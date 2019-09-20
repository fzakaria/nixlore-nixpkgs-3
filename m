From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrive: init at 2.3.9
Date: Fri, 20 Sep 2019 12:33:10 +0000
Message-ID: <69136.rc326605761@nixpkgs.nixlore.dev>
In-Reply-To: <69136.patch.b22d36f7683c@nixpkgs.nixlore.dev>
References: <69136@nixpkgs.nixlore.dev> <69136.patch.b22d36f7683c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69136#discussion_r326605761
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/onedrive/default.nix b/pkgs/applications/networking/sync/onedrive/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    pkgconfig
> +  ];
> +  buildInputs = [
> +    curl
> +    sqlite
> +  ];
> +  meta = with stdenv.lib; {
> +    description = "A complete tool to interact with OneDrive on Linux. Built following the UNIX philosophy";

```suggestion
    description = "A complete tool to interact with OneDrive on Linux";
```

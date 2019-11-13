From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onedrive: 2.3.10 -> 2.3.11
Date: Wed, 13 Nov 2019 19:24:52 +0000
Message-ID: <73360.rc345955046@nixpkgs.nixlore.dev>
In-Reply-To: <73360.patch.8d682cc1b505@nixpkgs.nixlore.dev>
References: <73360@nixpkgs.nixlore.dev> <73360.patch.8d682cc1b505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73360#discussion_r345955046
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/onedrive/default.nix b/pkgs/applications/networking/sync/onedrive/default.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
>      description = "A complete tool to interact with OneDrive on Linux";
>      homepage = "https://github.com/abraunegg/onedrive";
>      license = licenses.gpl3;
> -    maintainers = with maintainers; [ doronbehar ];
> +    maintainers = with maintainers; [ doronbehar srgom];

```suggestion
    maintainers = with maintainers; [ doronbehar srgom ];
```

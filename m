From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: update all versions
Date: Wed, 13 Nov 2019 11:16:06 +0000
Message-ID: <73165.rc345701965@nixpkgs.nixlore.dev>
In-Reply-To: <73165.patch.6fad697f96ab@nixpkgs.nixlore.dev>
References: <73165@nixpkgs.nixlore.dev> <73165.patch.6fad697f96ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73165#discussion_r345701965
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
> @@ -52,15 +52,15 @@ let
>    binDists = {
>      x86_64-linux = let bdist = bdistForArch { inUrl = "linux64"; inTar = "x64"; }; in {
>        alpha = {
> -        stable        = bdist { sha256 = "0b4hbpdcrh5hgip9q5dkmw22p66lcdhnr0kmb0w5dw6yi7fnxxh0"; version = "0.16.51"; withAuth = true; };
> -        experimental  = bdist { sha256 = "1q66chnxsdlaz1bj3al62iikyxvknj1vkwh5bcc46favy4wpqpzz"; version = "0.17.52"; withAuth = true; };
> +        stable        = bdist { sha256 = "0qasp5qm3q6zg4l077dpyyg7gx3mm0zszhvi41g95611hzrksrh6"; version = "0.17.74"; withAuth = true; };

```suggestion
        stable        = bdist { sha256 = "1p5zjib46d76ngyfwn593a3mhqn71nz9kyyxfv87z8xkhj5a47jf"; version = "0.17.74"; withAuth = true; };
```

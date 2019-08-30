From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_factorio:_experimental_0.17.52_=E2=86=92_0.17.6?= =?utf-8?q?6?=
Date: Fri, 30 Aug 2019 15:01:55 +0000
Message-ID: <67766.rc319552833@nixpkgs.nixlore.dev>
In-Reply-To: <67766.patch.6843e42a5712@nixpkgs.nixlore.dev>
References: <67766@nixpkgs.nixlore.dev> <67766.patch.6843e42a5712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67766#discussion_r319552833
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
> @@ -53,11 +53,11 @@ let
>      x86_64-linux = let bdist = bdistForArch { inUrl = "linux64"; inTar = "x64"; }; in {
>        alpha = {
>          stable        = bdist { sha256 = "0b4hbpdcrh5hgip9q5dkmw22p66lcdhnr0kmb0w5dw6yi7fnxxh0"; version = "0.16.51"; withAuth = true; };

also got a different sha here.
```suggestion
        stable        = bdist { sha256 = "1g5q19r0ggdnp8272l7s2h9gd4hqpdsxxkq7vhjsp1kl96nq8ays"; version = "0.16.51"; withAuth = true; };
```

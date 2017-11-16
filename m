From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/virtualisation/gcp:_Use_lib/make-disk-ima?= =?utf-8?q?ge_for_building_Google=E2=80=A6?=
Date: Thu, 16 Nov 2017 15:15:44 +0000
Message-ID: <23233.rc151441768@nixpkgs.nixlore.dev>
In-Reply-To: <23233.patch.4aa4ad7d1ddd@nixpkgs.nixlore.dev>
References: <23233@nixpkgs.nixlore.dev> <23233.patch.4aa4ad7d1ddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23233#discussion_r151441768
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-options.nix b/nixos/modules/virtualisation/google-options.nix
> @@ -0,0 +1,16 @@
> [...]
> +
> +{
> +  options = {
> +    gcp.computeImage.size = mkOption {
> +      type = types.int;
> +      default = 100*1024;
> +      description = ''
> +        The size of the disk image built by

Please specify the size unit.

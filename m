From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mark broken master
Date: Fri, 17 Apr 2020 04:48:12 +0000
Message-ID: <85417.rc409990639@nixpkgs.nixlore.dev>
In-Reply-To: <85417.patch.71f0413cf430@nixpkgs.nixlore.dev>
References: <85417@nixpkgs.nixlore.dev> <85417.patch.71f0413cf430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85417#discussion_r409990639
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/muse/default.nix b/pkgs/applications/audio/muse/default.nix
> @@ -42,5 +42,6 @@ stdenv.mkDerivation rec {
>      '';
>      license = licenses.gpl2Plus;
>      maintainers = with maintainers; [ orivej ];
> +    broken = true;

Please don't mark muse; backport of the fixes: #85424

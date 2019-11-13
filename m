From: "tekeri" <tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pbis-open: init at 9.1.0
Date: Wed, 13 Nov 2019 10:08:54 +0000
Message-ID: <73282.rc345669415@nixpkgs.nixlore.dev>
In-Reply-To: <73282.rc345665968@nixpkgs.nixlore.dev>
References: <73282@nixpkgs.nixlore.dev> <73282.rc345665968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73282#discussion_r345669415
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pbis/default.nix b/pkgs/tools/security/pbis/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  '';
> +  outputs = [ "out" "sys" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "BeyondTrust AD Bridge Open simplifies the process of joining non-Microsoft hosts to Active Directory domains";
> +    homepage = "https://github.com/BeyondTrust/pbis-open";
> +    license = with licenses; [ gpl2 lgpl21 ];
> +    platforms = with platforms; darwin ++ linux ++ freebsd;

nice catch!

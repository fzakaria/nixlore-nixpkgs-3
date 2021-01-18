From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allure: init at 2.7.0
Date: Mon, 18 Jan 2021 13:26:03 +0000
Message-ID: <47376.rc559565119@nixpkgs.nixlore.dev>
In-Reply-To: <47376.patch.b1c11ef11d90@nixpkgs.nixlore.dev>
References: <47376@nixpkgs.nixlore.dev> <47376.patch.b1c11ef11d90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47376#discussion_r559565119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/allure/default.nix b/pkgs/development/tools/allure/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    makeWrapper $out/share/${share-app-dir}/bin/allure $out/bin/${pname} \
> +      --prefix PATH : "${jre}/bin"
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://docs.qameta.io/allure/";
> +    description = ''
> +        A flexible lightweight multi-language test report tool

This is to long for description.

From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperkit: init at 0.20190201
Date: Thu, 13 Feb 2020 23:18:59 +0000
Message-ID: <65357.rc379173295@nixpkgs.nixlore.dev>
In-Reply-To: <65357.patch.a97f9fa034cb@nixpkgs.nixlore.dev>
References: <65357@nixpkgs.nixlore.dev> <65357.patch.a97f9fa034cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65357#discussion_r379173295
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/hyperkit/default.nix b/pkgs/applications/virtualization/hyperkit/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A toolkit for embedding hypervisor capabilities in your application";
> +    homepage = https://github.com/moby/hyperkit;
> +    maintainers = with maintainers; [ nicknovitski ];
> +    platforms = platforms.darwin;
> +    license = licenses.bsd3;

as far as I can see, their current license (from the README.md) looks more like bsd2.

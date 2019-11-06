From: "curiousleo" <curiousleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Wed, 06 Nov 2019 12:39:45 +0000
Message-ID: <72889.rc343071937@nixpkgs.nixlore.dev>
In-Reply-To: <72889.patch.d8fffbc7af61@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev> <72889.patch.d8fffbc7af61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#discussion_r343071937
X-GitHub-Login: curiousleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lorri/default.nix b/pkgs/tools/misc/lorri/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  # Note that https://travis-ci.org/target/lorri/builds/605036891 passed.
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Your project's nix-env";
> +    homepage = "https://github.com/target/lorri";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.Profpatsch ];

@Profpatsch :D - let me know if you're okay with this

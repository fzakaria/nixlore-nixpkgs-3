From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-google-auth: init at 0.0.29
Date: Sat, 01 Dec 2018 01:29:45 +0000
Message-ID: <50863.rc238045788@nixpkgs.nixlore.dev>
In-Reply-To: <50863.rc237533368@nixpkgs.nixlore.dev>
References: <50863@nixpkgs.nixlore.dev> <50863.rc237533368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50863#discussion_r238045788
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/aws-google-auth/default.nix b/pkgs/tools/admin/aws-google-auth/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  preCheck = ''
> +    export HOME=$TMPDIR
> +  '';
> +
> +  meta = with lib; {
> +    description = "Acquire AWS STS (temporary) credentials via Google Apps SAML Single Sign On";
> +    homepage = https://github.com/cevoaustralia/aws-google-auth;
> +    license = licenses.mit;

Sorry, I missed that. I added myself as maintainer.

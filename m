From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonobuoy: init at 0.15.0
Date: Sat, 06 Jul 2019 14:26:16 +0000
Message-ID: <63970.rc300832848@nixpkgs.nixlore.dev>
In-Reply-To: <63970.patch.0d8e17f32c30@nixpkgs.nixlore.dev>
References: <63970@nixpkgs.nixlore.dev> <63970.patch.0d8e17f32c30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63970#discussion_r300832848
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/sonobuoy/default.nix b/pkgs/applications/networking/cluster/sonobuoy/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    '';
> +    longDescription = ''
> +      Sonobuoy is a diagnostic tool that makes it easier to understand the state of
> +      a Kubernetes cluster by running a set of Kubernetes conformance tests in an
> +      accessible and non-destructive manner.
> +    '';
> +
> +    homepage    = https://github.com/heptio/sonobuoy;

Hint: We're probably going to deprecate unquoted URL syntax soon, if RFC 45 is approved.

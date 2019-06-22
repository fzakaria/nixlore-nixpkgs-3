From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-tool: init at 0.9.0
Date: Sat, 22 Jun 2019 22:30:04 +0000
Message-ID: <63655.rc296459049@nixpkgs.nixlore.dev>
In-Reply-To: <63655.rc296458479@nixpkgs.nixlore.dev>
References: <63655@nixpkgs.nixlore.dev> <63655.rc296458479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63655#discussion_r296459049
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia-tool/default.nix b/pkgs/tools/security/sequoia-tool/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "sequoia-pgp";
> +    repo = "sequoia";
> +    rev = "v${version}";
> +    sha256 = "19k3vsaz0iqm0qxqadlfsnrnprn4lrb8078mm2if3gq7klb5csjb";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig clang libclang ];
> +  buildInputs = [ capnproto nettle openssl sqlite ];

Thank you!

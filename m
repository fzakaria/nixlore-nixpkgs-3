From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-plugins: 1.1.10 -> 1.1.13
Date: Tue, 24 Dec 2019 02:03:06 +0000
Message-ID: <76317.rc361043888@nixpkgs.nixlore.dev>
In-Reply-To: <76317.patch.5aa18d71ff97@nixpkgs.nixlore.dev>
References: <76317@nixpkgs.nixlore.dev> <76317.patch.5aa18d71ff97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76317#discussion_r361043888
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lsp-plugins/default.nix b/pkgs/applications/audio/lsp-plugins/default.nix
> @@ -5,36 +5,24 @@
> [...]
>      owner = "sadko4u";
>      repo = pname;
>      rev = "${pname}-${version}";
> -    sha256 = "09gmwzh1gq1q2lxn8fc1bpdh02h8vr7r0i040c1nx256wgfsarqb";
> +    sha256 = "00mhrr873kgcnqy3q0yi1r5zacfcvz7fqpzsmfhw5d095jm970al";
>    };
>  
>    nativeBuildInputs = [ pkgconfig php expat ];

expat seems to be no longer used.

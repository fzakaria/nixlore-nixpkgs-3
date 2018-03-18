From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-orienteering-mapper: init at 0.8.1
Date: Sun, 18 Mar 2018 15:26:52 +0000
Message-ID: <37326.rc175292769@nixpkgs.nixlore.dev>
In-Reply-To: <37326.patch.71d2ab08a3fb@nixpkgs.nixlore.dev>
References: <37326@nixpkgs.nixlore.dev> <37326.patch.71d2ab08a3fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37326#discussion_r175292769
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/clipper/default.nix b/pkgs/development/libraries/clipper/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "09q6jc5k7p9y5d75qr2na5d1gm0wly5cjnffh127r04l47c20hx1";
> +  };
> +
> +  sourceRoot = "cpp";
> +
> +  buildInputs = [ ];
> +
> +  nativeBuildInputs = [ cmake unzip ];

Add ninja.

From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afterburn: init at 4.6.0
Date: Fri, 13 Sep 2019 19:45:35 +0000
Message-ID: <68680.rc324342245@nixpkgs.nixlore.dev>
In-Reply-To: <68680.rc324306759@nixpkgs.nixlore.dev>
References: <68680@nixpkgs.nixlore.dev> <68680.rc324306759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68680#discussion_r324342245
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/afterburn/default.nix b/pkgs/tools/admin/afterburn/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/coreos/cargo";
> +    description = "This is a small utility, typically used in conjunction with Ignition, which reads metadata from a given cloud-provider and applies it to the system.";
> +    license = stdenv.lib.licenses.asl20;

Done!

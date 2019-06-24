From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Backport "cargo-license: init at 0.2.0" to release-19.03
Date: Mon, 24 Jun 2019 15:12:52 +0000
Message-ID: <63728.rc296774300@nixpkgs.nixlore.dev>
In-Reply-To: <63728.patch.c46acba8b30a@nixpkgs.nixlore.dev>
References: <63728@nixpkgs.nixlore.dev> <63728.patch.c46acba8b30a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63728#discussion_r296774300
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/cargo-license/default.nix b/pkgs/tools/package-management/cargo-license/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "0xxgl9d695ncrxz29125wag285dwxpwc3fym0ixgj5fqbnkbx75g";
> +  };
> +
> +  cargoPatches = [ ./add-Cargo.lock.patch ];
> +
> +  cargoSha256 = "0jc84v8fxzzyfkcnfr9vrdblw5vdk54nzpch5lcarzfsarncqxw7";
> +
> +  meta = with lib; {

`homepage` please :)
https://github.com/onur/cargo-license

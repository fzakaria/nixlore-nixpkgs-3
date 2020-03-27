From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] discourse: init at 2.4.1
Date: Fri, 27 Mar 2020 10:15:57 +0000
Message-ID: <83438.rc399161365@nixpkgs.nixlore.dev>
In-Reply-To: <83438.rc398792666@nixpkgs.nixlore.dev>
References: <83438@nixpkgs.nixlore.dev> <83438.rc398792666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83438#discussion_r399161365
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/mail-receiver.nix b/pkgs/servers/web-apps/discourse/mail-receiver.nix
> @@ -0,0 +1,51 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "discourse";
> +    repo = "${pname}";
> +    rev = "v${version}";
> +    sha256 = "17rqvj0z5fy928wx0pmdnay89f24y0gjrj215bjpfy2lnf5n5h67";
> +  };
> +
> +  buildInputs = [ makeWrapper ];

Fixed, thanks.

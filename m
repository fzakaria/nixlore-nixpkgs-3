From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feed2mail: init at 2020-03-10
Date: Mon, 18 Jan 2021 00:09:48 +0000
Message-ID: <82268.rc559261010@nixpkgs.nixlore.dev>
In-Reply-To: <82268.patch.e2d1890b08f6@nixpkgs.nixlore.dev>
References: <82268@nixpkgs.nixlore.dev> <82268.patch.e2d1890b08f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82268#discussion_r559261010
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/feed2mail/default.nix b/pkgs/tools/misc/feed2mail/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jonashaag";
> +    repo = pname;
> +    rev = "facd4d207bd7332f06b46b59a190710affa6c493";
> +    sha256 = "0md75l93s03zxza8gmlqa9a9z88474wkk33h84wd7p9f91gvi0k3";
> +  };
> +
> +  propagatedBuildInputs = with python2Packages; [ html2text feedparser ];

Can we use python3?

From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unoconv: 0.6 -> 0.8.2
Date: Thu, 16 Jan 2020 16:36:39 +0000
Message-ID: <77832.rc367524565@nixpkgs.nixlore.dev>
In-Reply-To: <77832.patch.f7a17cb958d8@nixpkgs.nixlore.dev>
References: <77832@nixpkgs.nixlore.dev> <77832.patch.f7a17cb958d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77832#discussion_r367524565
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/unoconv/default.nix b/pkgs/tools/text/unoconv/default.nix
> @@ -7,19 +7,19 @@
> [...]
> +  version = "0.8.2";
> +
> +  src = pkgs.fetchFromGitHub {
> +    owner = "unoconv";
> +    repo = "unoconv";
> +    rev = "c3ff8937b12e5bf150861888ef86417f3f4de65c";
> +    sha256 = "0ix605lk0k3hv241jb2kf4jq5744q2wh9x0pzkmay5m126vv8kq4";
> +    # date = 2019-09-26T20:52:20+02:00;

I don’t think we need this line.

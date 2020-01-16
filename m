From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unoconv: 0.6 -> 0.8.2
Date: Thu, 16 Jan 2020 16:37:02 +0000
Message-ID: <77832.rc367524773@nixpkgs.nixlore.dev>
In-Reply-To: <77832.patch.f7a17cb958d8@nixpkgs.nixlore.dev>
References: <77832@nixpkgs.nixlore.dev> <77832.patch.f7a17cb958d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77832#discussion_r367524773
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/unoconv/default.nix b/pkgs/tools/text/unoconv/default.nix
> @@ -7,19 +7,19 @@
> [...]
> -    sha256 = "1m3kv942zf5rzyrbkil0nhmyq9mm3007y64bb3s7w88mhr5n23kr";
> +  name = "unoconv";
> +  version = "0.8.2";
> +
> +  src = pkgs.fetchFromGitHub {
> +    owner = "unoconv";
> +    repo = "unoconv";
> +    rev = "c3ff8937b12e5bf150861888ef86417f3f4de65c";

Is there no tag for the release?

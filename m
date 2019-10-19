From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stups: init at 1.1.21
Date: Sat, 19 Oct 2019 17:35:54 +0000
Message-ID: <71389.rc336746588@nixpkgs.nixlore.dev>
In-Reply-To: <71389.rc336746240@nixpkgs.nixlore.dev>
References: <71389@nixpkgs.nixlore.dev> <71389.rc336746240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71389#discussion_r336746588
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stups-cli-support/default.nix b/pkgs/development/python-modules/stups-cli-support/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  meta = with lib; {
> +    description = "Helper library for all STUPS command line tools.";
> +    homepage = "https://github.com/zalando-stups/stups-cli-support";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.mschuwalow ];
> +  };
> +
> +  src = builtins.fetchTarball {

thanks!

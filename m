From: "carlosdagos" <carlosdagos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] go-jira: init at 0.1.14
Date: Thu, 01 Jun 2017 07:04:22 +0000
Message-ID: <26240.rc119540959@nixpkgs.nixlore.dev>
In-Reply-To: <26240.rc119499719@nixpkgs.nixlore.dev>
References: <26240@nixpkgs.nixlore.dev> <26240.rc119499719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26240#discussion_r119540959
X-GitHub-Login: carlosdagos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/go-jira/default.nix b/pkgs/applications/misc/go-jira/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    description = "simple command line client for Atlassian's Jira service written in Go";
> +    homepage = "https://github.com/Netflix-Skunkworks/go-jira";
> +    licence = stdenv.lib.licenses.asl20;
> +    platforms = stdenv.lib.platforms.linux;
> +  };
> +
> +  src = fetchurl {
> +    url = https://github.com/Netflix-Skunkworks/go-jira/releases/download/v0.1.14/jira-linux-amd64;

Aha. Nice, I took the fast lane with the binary download, but I can do `go2nix`. I'll try to look for some examples.

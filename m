From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add/Update python packages
Date: Sat, 20 Jul 2019 19:14:09 +0000
Message-ID: <64962.rc305590067@nixpkgs.nixlore.dev>
In-Reply-To: <64962.rc305574493@nixpkgs.nixlore.dev>
References: <64962@nixpkgs.nixlore.dev> <64962.rc305574493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64962#discussion_r305590067
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urllib3/default.nix b/pkgs/development/python-modules/urllib3/default.nix
> @@ -4,6 +4,8 @@
> 
>  buildPythonPackage rec {
>    pname = "urllib3";
> +  # XXX: snowflake-connector-python v1.8.5 depends on urllib3 1.21.1 >= version <1.25

done.

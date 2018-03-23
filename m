From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] syslog-ng: enable SMTP destination
Date: Fri, 23 Mar 2018 16:20:16 +0000
Message-ID: <37674.rc176788486@nixpkgs.nixlore.dev>
In-Reply-To: <37674.patch.aab5e4becb4b@nixpkgs.nixlore.dev>
References: <37674@nixpkgs.nixlore.dev> <37674.patch.aab5e4becb4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37674#discussion_r176788486
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libesmtp/default.nix b/pkgs/development/libraries/libesmtp/default.nix
> @@ -0,0 +1,12 @@
> [...]
> +  name = "libESMTP-${version}";
> +  version = "1.0.6";
> +
> +  src = fetchurl {
> +    url = "http://brianstafford.info/libesmtp/libesmtp-1.0.6.tar.bz2";
> +    sha256 = "02zbniyz7qys1jmx3ghx21kxmns1wc3hmv80gp7ag7yra9f1m9nh";
> +  };
> +}

Please include at least a `meta` attribute set with a description and the license.

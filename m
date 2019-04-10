From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edb: init at 1.3.0
Date: Wed, 10 Apr 2019 11:53:08 +0000
Message-ID: <58962.rc273919197@nixpkgs.nixlore.dev>
In-Reply-To: <58962.rc272241865@nixpkgs.nixlore.dev>
References: <58962@nixpkgs.nixlore.dev> <58962.rc272241865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58962#discussion_r273919197
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/edb/default.nix b/pkgs/development/tools/misc/edb/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  version = "2019-04-04";
> +
> +  src = fetchFromGitHub {
> +    owner = "eteran";
> +    repo = "edb-debugger";
> +    rev = "77e5ebf497ff489827fe1b4b5861a77688aa3729";
> +    fetchSubmodules = true;
> +    sha256 = "1pfz65q5p1cpr2jz8mwpdhyckk7rx21inha4a65ykpim745n18c5";

Ah sorry for having misled you about  `fetchSubmodules`. I stand corrected. It is nice that you found a way out.

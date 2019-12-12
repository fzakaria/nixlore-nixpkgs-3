From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-my: init at 1.1.2
Date: Thu, 12 Dec 2019 00:55:21 +0000
Message-ID: <71378.rc356911928@nixpkgs.nixlore.dev>
In-Reply-To: <71378.rc337204242@nixpkgs.nixlore.dev>
References: <71378@nixpkgs.nixlore.dev> <71378.rc337204242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71378#discussion_r356911928
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-my/default.nix b/pkgs/applications/version-management/git-and-tools/git-my/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "davidosomething";
> +    repo = "git-my";
> +    rev = version;
> +    sha256 = "0jji5zw25jygj7g4f6f3k0p0s9g37r8iad8pa0s67cxbq2v4sc0v";
> +  };
> +

The other Git & tools scripts don't seem to do this, though?

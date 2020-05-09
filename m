From: "rpearce" <rpearce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bashcards v0.1.2
Date: Sat, 09 May 2020 18:42:10 +0000
Message-ID: <87408.rc422531217@nixpkgs.nixlore.dev>
In-Reply-To: <87408.rc422528939@nixpkgs.nixlore.dev>
References: <87408@nixpkgs.nixlore.dev> <87408.rc422528939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87408#discussion_r422531217
X-GitHub-Login: rpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bashcards/default.nix b/pkgs/tools/misc/bashcards/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rpearce";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1hcdinyfffnaxh7kd6h4fz749llclh4biaj783v9vs53aklghpks";
> +  };
> +
> +  phases = "unpackPhase installPhase";

Got it. Will do.

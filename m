From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kcli: init at 1.8.2
Date: Wed, 01 Jan 2020 23:05:34 +0000
Message-ID: <76791.rc362348239@nixpkgs.nixlore.dev>
In-Reply-To: <76791.patch.26839ae433dc@nixpkgs.nixlore.dev>
References: <76791@nixpkgs.nixlore.dev> <76791.patch.26839ae433dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76791#discussion_r362348239
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1471,6 +1471,12 @@
>      githubId = 143982;
>      name = "Charles Strahan";
>    };
> +  cswank = {

Please put this change in a separate commit than the kcli init.

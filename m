From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-jira: init at 1.0.17
Date: Mon, 23 Apr 2018 13:03:40 +0000
Message-ID: <39363.rc183385977@nixpkgs.nixlore.dev>
In-Reply-To: <39363.patch.49f02db58c1f@nixpkgs.nixlore.dev>
References: <39363@nixpkgs.nixlore.dev> <39363.patch.49f02db58c1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39363#discussion_r183385977
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/go-jira/default.nix b/pkgs/applications/misc/go-jira/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  src = fetchgit {
> +    inherit rev;
> +    url = "https://gopkg.in/Netflix-Skunkworks/go-jira.v1";
> +    sha256 = "0ap5dzikp934mawigmv7ighajr5yxpck2gpnb2cmkc1p6qa6gn4v";
> +  };
> +
> +  meta = {

Would you like to become the maintener of this packet? In this case, could you add yourself to the maintainers list?

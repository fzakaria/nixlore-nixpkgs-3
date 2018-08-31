From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eternal-terminal: 4.1.2 -> 5.1.0
Date: Fri, 31 Aug 2018 06:02:55 +0000
Message-ID: <45834.rc214251202@nixpkgs.nixlore.dev>
In-Reply-To: <45834.patch.a59366e784b8@nixpkgs.nixlore.dev>
References: <45834@nixpkgs.nixlore.dev> <45834.patch.a59366e784b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45834#discussion_r214251202
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/eternal-terminal/default.nix b/pkgs/tools/networking/eternal-terminal/default.nix
> @@ -2,13 +2,13 @@
> [...]
>    name = "eternal-terminal-${version}";
> -  version = "4.1.2";
> +  version = "5.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "MisterTea";
>      repo = "EternalTCP";
>      rev = "refs/tags/et-v${version}";

Weird that they use explicit tag, even if there are no potentially conflicting branches.

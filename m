From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (jira-cli) init at 2.2
Date: Wed, 25 Apr 2018 21:54:46 +0000
Message-ID: <30833.rc184217602@nixpkgs.nixlore.dev>
In-Reply-To: <30833.rc183945386@nixpkgs.nixlore.dev>
References: <30833@nixpkgs.nixlore.dev> <30833.rc183945386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30833#discussion_r184217602
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2993,6 +2993,23 @@ in {
>  
>    };
>  
> +  hiro = buildPythonPackage rec {

Aha - I'd misunderstood as applying to the keyrings set until you'd realized that alt was only a child to get the `.`. I'll take this on presently.

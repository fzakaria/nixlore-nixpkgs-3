From: "umazalakain" <umazalakain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subliminal: init at 2.0.5
Date: Sat, 20 May 2017 08:22:10 +0000
Message-ID: <25889.rc117605056@nixpkgs.nixlore.dev>
In-Reply-To: <25889.rc117604009@nixpkgs.nixlore.dev>
References: <25889@nixpkgs.nixlore.dev> <25889.rc117604009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25889#discussion_r117605056
X-GitHub-Login: umazalakain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9367,6 +9367,29 @@ in {
>      };
>    };
>  
> +  subliminal = buildPythonApplication rec {

I read that I should add it here in the nixpkgs manual, I'll move it to its own dir and then import.

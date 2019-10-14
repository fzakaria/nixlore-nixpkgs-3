From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlit: init at 0.49.0
Date: Mon, 14 Oct 2019 23:32:21 +0000
Message-ID: <70909.rc334700402@nixpkgs.nixlore.dev>
In-Reply-To: <70909.rc334699781@nixpkgs.nixlore.dev>
References: <70909@nixpkgs.nixlore.dev> <70909.rc334699781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70909#discussion_r334700402
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25048,4 +25048,5 @@ in
>  
>    keycard-cli = callPackage ../tools/security/keycard-cli {};
>  
> +  streamlit = callPackage ../applications/science/machine-learning/streamlit { };

For an example, docker-compose:

https://github.com/NixOS/nixpkgs/blob/7774945b70d1b57f2b7fc944e952119d33655b12/pkgs/top-level/all-packages.nix#L200
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/docker-compose/default.nix

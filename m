From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlit: init at 0.49.0
Date: Tue, 15 Oct 2019 01:39:49 +0000
Message-ID: <70909.rc334721879@nixpkgs.nixlore.dev>
In-Reply-To: <70909.rc334699923@nixpkgs.nixlore.dev>
References: <70909@nixpkgs.nixlore.dev> <70909.rc334699923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70909#discussion_r334721879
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

yep, it's not, but some where that roughly makes sense.... I think most people would like to avoid just a completely random listing.

there's a steamlink package, probably after that

From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlit: init at 0.49.0
Date: Mon, 14 Oct 2019 23:35:38 +0000
Message-ID: <70909.rc334701043@nixpkgs.nixlore.dev>
In-Reply-To: <70909.rc334699923@nixpkgs.nixlore.dev>
References: <70909@nixpkgs.nixlore.dev> <70909.rc334699923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70909#discussion_r334701043
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25048,4 +25048,5 @@ in
>  
>    keycard-cli = callPackage ../tools/security/keycard-cli {};
>  
> +  streamlit = callPackage ../applications/science/machine-learning/streamlit { };

I can try. That file itself is not exactly alphabetized, so I am not sure what would the best place. Suggestions?

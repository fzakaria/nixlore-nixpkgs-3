From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nylas-mail: 2.0.32
Date: Wed, 05 Jul 2017 21:46:25 +0000
Message-ID: <25600.rc125765706@nixpkgs.nixlore.dev>
In-Reply-To: <25600.rc125752440@nixpkgs.nixlore.dev>
References: <25600@nixpkgs.nixlore.dev> <25600.rc125752440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25600#discussion_r125765706
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15910,6 +15910,8 @@ with pkgs;
>  
>    thinkingRock = callPackage ../applications/misc/thinking-rock { };
>  
> +  nylas-mail = callPackage ../applications/networking/mailreaders/nylas-mail { };

Not sure: it could remind that it is a binary patching and maybe incentivise someone to do a source build (and adding a source build would not be confusing in this case)

From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nylas-mail: 2.0.32
Date: Wed, 05 Jul 2017 23:13:26 +0000
Message-ID: <25600.rc125779593@nixpkgs.nixlore.dev>
In-Reply-To: <25600.rc125752440@nixpkgs.nixlore.dev>
References: <25600@nixpkgs.nixlore.dev> <25600.rc125752440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25600#discussion_r125779593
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

Please ping me when you do — GitHub PR update notifications are either buggy or non-existent, not sure which

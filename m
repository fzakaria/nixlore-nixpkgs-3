From: "equirosa" <equirosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edbrowse: 3.7.4 -> 3.7.6
Date: Thu, 12 Dec 2019 17:35:06 +0000
Message-ID: <75087.rc357277507@nixpkgs.nixlore.dev>
In-Reply-To: <75087.rc357272982@nixpkgs.nixlore.dev>
References: <75087@nixpkgs.nixlore.dev> <75087.rc357272982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75087#discussion_r357277507
X-GitHub-Login: equirosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/edbrowse/default.nix b/pkgs/applications/editors/edbrowse/default.nix
> @@ -1,26 +1,11 @@
> [...]
> -    # Fix build against recent libcurl
> -    (fetchpatch {
> -      url = https://github.com/CMB/edbrowse/commit/5d2b9e21fdf019f461ebe62738d615428d5db963.diff;
> -      sha256 = "167q8n0syj3iv6lxrbpv4kvb63j4byj4qxrxayy08bah3pss3gky";
> -    })
> -  ];
> -
> -  postPatch = ''

Ohhh I see... Fixed :sweat_smile:

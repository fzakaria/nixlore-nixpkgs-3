From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird, thunderbird-bin: 45.8.0 -> 52.0
Date: Thu, 06 Apr 2017 11:24:11 +0000
Message-ID: <24623.rc110136950@nixpkgs.nixlore.dev>
In-Reply-To: <24623.rc110004114@nixpkgs.nixlore.dev>
References: <24623@nixpkgs.nixlore.dev> <24623.rc110004114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24623#discussion_r110136950
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
> @@ -116,6 +119,8 @@ stdenv.mkDerivation {
>        stdenv.cc.cc
>      ];
>  
> +  buildInputs = [ makeWrapper gtk3 defaultIconTheme ];

Fixed. I will also fix `firefox-bin` after this PR is merged.

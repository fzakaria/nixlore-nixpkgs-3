From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono-zeroconf: remove broken package
Date: Fri, 20 Sep 2019 12:16:59 +0000
Message-ID: <69149.rc326600356@nixpkgs.nixlore.dev>
In-Reply-To: <69149.rc326599935@nixpkgs.nixlore.dev>
References: <69149@nixpkgs.nixlore.dev> <69149.rc326599935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69149#discussion_r326600356
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -217,6 +217,7 @@ mapAliases ({
>    mlt-qt5 = libsForQt5.mlt;  # added 2015-12-19
>    mobile_broadband_provider_info = mobile-broadband-provider-info; # added 2018-02-25
>    module_init_tools = kmod; # added 2016-04-22
> +  mono-zeroconf = throw "deprecated 2019-09-20: abandoned by upstream."

I wish git commit --amend would tell me when I've forgotten to git add the change :/ sorry.

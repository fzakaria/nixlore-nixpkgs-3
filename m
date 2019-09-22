From: "hkjn" <hkjn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add ledger_agent, trezor_agent and keepkey_agent packages
Date: Sun, 22 Sep 2019 14:52:41 +0000
Message-ID: <69153.rc326905047@nixpkgs.nixlore.dev>
In-Reply-To: <69153.rc326867726@nixpkgs.nixlore.dev>
References: <69153@nixpkgs.nixlore.dev> <69153.rc326867726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69153#discussion_r326905047
X-GitHub-Login: hkjn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21695,6 +21695,8 @@ in
>  
>    jormungandr = callPackage ../applications/blockchains/jormungandr { };
>  
> +  ledgeragent = callPackage ../applications/misc/ledgeragent { };

Thanks, good call. Done.

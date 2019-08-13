From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] icedtea_web: 1.7.1 -> 1.8.3 (fixes CVE-2019-10185, CVE-2019-10181, CVE-2019-10182)
Date: Tue, 13 Aug 2019 06:26:21 +0000
Message-ID: <66422.rc313235632@nixpkgs.nixlore.dev>
In-Reply-To: <66422.rc312764660@nixpkgs.nixlore.dev>
References: <66422@nixpkgs.nixlore.dev> <66422.rc312764660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66422#discussion_r313235632
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7227,6 +7227,8 @@ in
>    adoptopenjdk-bin = adoptopenjdk-hotspot-bin-11;
>    adoptopenjdk-jre-bin = adoptopenjdk-jre-hotspot-bin-11;
>  
> +  adoptopenjdk-icedtea-web = icedtea_web;

I see. However at the moment the package is defined in `development/compilers/icedtea-web`, should I rename the folder too?
In this case, I'd rather submit a new PR with the package name change.

So, should I go ahead and rename everything in this PR, or would it be better merge this PR with the CE fixes and have a new PR with the package rename?
My preference goes to the latter option, what do you think?

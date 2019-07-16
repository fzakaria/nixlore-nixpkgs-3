From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.NetServerSSPrefork: init at 0.06pre
Date: Tue, 16 Jul 2019 21:44:23 +0000
Message-ID: <56267.rc304133669@nixpkgs.nixlore.dev>
In-Reply-To: <56267.patch.b156dd9fda45@nixpkgs.nixlore.dev>
References: <56267@nixpkgs.nixlore.dev> <56267.patch.b156dd9fda45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56267#discussion_r304133669
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -15799,6 +15816,22 @@ let
>      buildInputs = [ TestSharedFork ];
>    };
>  
> +  TestUNIXSock = buildPerlModule rec {
> +    name = "Test-UNIXSock-0.2";

0.4 is now available

From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fire: init at 0.1.3
Date: Mon, 06 Aug 2018 15:40:35 +0000
Message-ID: <44493.rc207937831@nixpkgs.nixlore.dev>
In-Reply-To: <44493.rc207730921@nixpkgs.nixlore.dev>
References: <44493@nixpkgs.nixlore.dev> <44493.rc207730921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44493#discussion_r207937831
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -17597,6 +17597,8 @@ EOF
>  
>    simpy = callPackage ../development/python-modules/simpy { };
>  
> +  fire = callPackage ../development/python-modules/fire { };

Thanks for reviewing!

That file is actually so chaotic and long that one would be inclined to find another ordering mechanism. The alphabetic order is too broken. Search is the only reasonable way of finding anything in thousands of lines, and that is probably how everyone finds their stuff. So adding new modules at the end seems just as reasonable. But of course there is nothing against alphabetic ordering...

I've swapped it somewhere where it seems more alphabetic...

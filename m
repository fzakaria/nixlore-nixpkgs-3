From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitebrowser: 3.10.0 -> 3.10.1 and make it work with Qt 5.9
Date: Fri, 03 Nov 2017 05:32:58 +0000
Message-ID: <31120.rc148712305@nixpkgs.nixlore.dev>
In-Reply-To: <31120.rc148688411@nixpkgs.nixlore.dev>
References: <31120@nixpkgs.nixlore.dev> <31120.rc148688411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31120#discussion_r148712305
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sqlitebrowser/default.nix b/pkgs/development/tools/database/sqlitebrowser/default.nix
> @@ -1,32 +1,42 @@
> [...]
> -    homepage = http://sqlitebrowser.org/;
> -    license = licenses.gpl3;
> -    maintainers = [ maintainers.matthiasbeyer ];
> -    platforms = platforms.linux; # can only test on linux
> +    homepage    = http://sqlitebrowser.org/;
> +    license     = licenses.gpl3;
> +    maintainers = with maintainers; [ matthiasbeyer ];
> +    platforms   = platforms.linux; # can only test on linux

We need a style guide...

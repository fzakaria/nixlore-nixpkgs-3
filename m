From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] [WIP] PHP: Make the default package more sane
Date: Tue, 17 Mar 2020 20:21:35 +0000
Message-ID: <82794.rc393946155@nixpkgs.nixlore.dev>
In-Reply-To: <82794.rc393903649@nixpkgs.nixlore.dev>
References: <82794@nixpkgs.nixlore.dev> <82794.rc393903649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82794#discussion_r393946155
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -1,196 +1,111 @@
> [...]
> -  , pcntlSupport ? config.php.pcntl or true
> -  , pdo_odbcSupport ? config.php.pdo_odbc or true
> -  , postgresqlSupport ? config.php.postgresql or true
> -  , pdo_pgsqlSupport ? config.php.pdo_pgsql or true
> -  , readlineSupport ? config.php.readline or true
> -  , sqliteSupport ? config.php.sqlite or true
> -  , soapSupport ? (config.php.soap or true) && (libxml2Support)
> -  , zlibSupport ? config.php.zlib or true

I've added these to the release log now in 87616d92cb5 :)

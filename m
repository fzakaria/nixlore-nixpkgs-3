From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tomcat: regression in master: type specification for services.tomcat.virtualHosts is wrong
Date: Thu, 02 Aug 2018 15:44:34 +0000
Message-ID: <44361.c409972858@nixpkgs.nixlore.dev>
In-Reply-To: <44361@nixpkgs.nixlore.dev>
References: <44361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44361#issuecomment-409972858
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's only semi-related, but why on earth is the type of `services.tomcat.webapps` a list of packages, and not just a list of paths or strings?? It severely limits the configuration options for no apparent gain.

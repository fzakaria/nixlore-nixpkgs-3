From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: winemaker (part of wine) references /usr/bin/perl
Date: Sat, 29 Dec 2018 00:19:52 +0000
Message-ID: <53020.c450446750@nixpkgs.nixlore.dev>
In-Reply-To: <53020@nixpkgs.nixlore.dev>
References: <53020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53020#issuecomment-450446750
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/GloriousEggroll/wine-winehq-mirror/blob/0a72708126f5b8fc06698172d973bb529944c3bf/tools/winemaker/winemaker#L1

patchShebangs should get this when `perl` is in `buildInputs`.

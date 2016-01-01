From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wkhtmltopdf build failed on darwin
Date: Fri, 01 Jan 2016 01:24:09 +0000
Message-ID: <11861.c168272785@nixpkgs.nixlore.dev>
In-Reply-To: <11861@nixpkgs.nixlore.dev>
References: <11861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11861#issuecomment-168272785
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"/nix/store/s150x6ps466da9pfmpbvja0vq88542w7-mariadb-10.1.9.drv" -> "/nix/store/6br54284zm1bzqf8qmv16hk15d50vky6-qt-mod-4.8.6.drv"
"/nix/store/nrd3i5d69s65i37myyg49b61apw8slgi-postgresql-9.4.5.drv" -> "/nix/store/6br54284zm1bzqf8qmv16hk15d50vky6-qt-mod-4.8.6.drv"

so mariadb and postgresql are dependencys of qt-mod-4.8.6. that is not needed here

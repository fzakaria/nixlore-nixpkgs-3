From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql: reorganize package and its extensions
Date: Sat, 19 Jan 2019 16:40:00 +0000
Message-ID: <54319.c455795175@nixpkgs.nixlore.dev>
In-Reply-To: <54319@nixpkgs.nixlore.dev>
References: <54319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54319#issuecomment-455795175
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On this branch I tried both pkgs.postgresqlPackages.postgis and (postgis.override { postgresql = postgresql} ) and they failed.

The first one told me postgis did not exist and the second one gave me the following error:

pdfsdk_headers.h:53:10: fatal error: goo/gtypes.h: No such file or directory

On thoughtpolice's PR the first version works, on 18.09, the second version works.

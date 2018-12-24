From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redshift, localtime can't talk to geoclue
Date: Mon, 24 Dec 2018 13:53:32 +0000
Message-ID: <44725.c449736965@nixpkgs.nixlore.dev>
In-Reply-To: <44725@nixpkgs.nixlore.dev>
References: <44725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44725#issuecomment-449736965
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1) this commit didn't make it in last release 
and could be potentially an issue https://gitlab.freedesktop.org/geoclue/geoclue/commit/c9f4dc72ccbc6cb18ab348f6a1a3f7937c4bc58f

2) I'm testing now backporting meson bump to 18.09 as it's required by latest geoclue2

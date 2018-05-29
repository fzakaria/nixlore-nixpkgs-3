From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 2.18.17 -> 2.18.20
Date: Tue, 29 May 2018 21:24:50 +0000
Message-ID: <41195.c392950258@nixpkgs.nixlore.dev>
In-Reply-To: <41195@nixpkgs.nixlore.dev>
References: <41195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41195#issuecomment-392950258
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know, qgis-2 is qt4 based. The qt5 port is part of qgis 3.

It will come with https://github.com/NixOS/nixpkgs/pull/38022 but might not replace qgis2 yet. Qgis3 based LTS is planed for october 2018, so probably for nixos-19.03 (https://qgis.org/en/site/getinvolved/development/roadmap.html#release-schedule)

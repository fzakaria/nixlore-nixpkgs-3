From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Boost Updates
Date: Tue, 23 Sep 2014 12:57:04 +0000
Message-ID: <4085.c56515119@nixpkgs.nixlore.dev>
In-Reply-To: <4085@nixpkgs.nixlore.dev>
References: <4085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4085#issuecomment-56515119
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I don't understand the problem, make sure all reverse dependencies build successfully and then go with oneliner change to bump boost. Packages that I care about are `spring`, `springLobby` and `libreoffice`. Others are failing, but I don't have time currently to provide a full list.

I've spent last month (countless hours) trying to get build failures to zero. Unfinished WIP merges make the situation worse and greatly impact our quality of packages.

Also, having Boost 1.55 seems to be preferred upstream version in distributions for the moment.

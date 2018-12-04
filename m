From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] materia-theme: 20181115 -> 20181125
Date: Tue, 04 Dec 2018 11:24:59 +0000
Message-ID: <51492.c444067060@nixpkgs.nixlore.dev>
In-Reply-To: <51492@nixpkgs.nixlore.dev>
References: <51492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51492#issuecomment-444067060
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Do you think this could live under pkgs/data/themes instead of misc/themes ? And be declared in the ### DATA section of all-packages.nix

>I know ATM every others themes are under that top-level misc but it is too generic and it would be logical for themes to live next to icons and fonts and such.

I agree. In general theme files are installed under `/share/themes` and are data. But there are a few exceptions, which installs also some executable libraries, like the murrine gtk engine.

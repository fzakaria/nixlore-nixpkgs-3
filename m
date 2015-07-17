From: "flat235" <flat235@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Akonadi should include MySQL as BuildInput
Date: Fri, 17 Jul 2015 23:36:40 +0000
Message-ID: <1053.c122450640@nixpkgs.nixlore.dev>
In-Reply-To: <1053@nixpkgs.nixlore.dev>
References: <1053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1053#issuecomment-122450640
X-GitHub-Login: flat235
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is still there for me. unstable channel, kde4, all the kde stuff (except games and toys I think). The error is that the db isn't booting because default_home is set to /not/a/real/dir (says akonadi error log). To be honest I am not sure if it uses mysql or mariadb since I don't know how to find out / force one of them. Maybe the issue vanishes for people who setup a global database, thereby setting the default_home var for all dbs?

From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zoneminder: fix some issues with database.createLocally option
Date: Mon, 24 Jun 2019 00:00:21 +0000
Message-ID: <63622.c504799595@nixpkgs.nixlore.dev>
In-Reply-To: <63622@nixpkgs.nixlore.dev>
References: <63622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63622#issuecomment-504799595
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > List of database names and their initial schemas that should be used to create databases on the **first** startup of MySQL.

Nicely caught. Wouldn't it be awesome if the mysql module actually did something similar to what you did manually? Cough, cough...

By the way, I ripped out ZM some time ago, so I'm not able to test it, but maybe a nixos test for this would be good?

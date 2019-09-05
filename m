From: "emmanuelthome" <emmanuelthome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gf2x: disable hardware-specific code
Date: Thu, 05 Sep 2019 10:39:40 +0000
Message-ID: <45299.c528305601@nixpkgs.nixlore.dev>
In-Reply-To: <45299@nixpkgs.nixlore.dev>
References: <45299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45299#issuecomment-528305601
X-GitHub-Login: emmanuelthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Then yes, it's a bug in 1.2 ; fixed by later commits (58beff3 -- unfortunately no further release ever happened), and also in the master branch.

I'm going to release the master branch (9c3a76f passes all tests), pending maybe a few last-minute fixes if something pops up (nothing comes to mind, but I've got a few further integration tests to make).

If you could give a go to git version 9c3a76f and confirms that things work well, that would be great,

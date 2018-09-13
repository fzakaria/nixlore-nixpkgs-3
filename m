From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papi: init at 5.6.0
Date: Thu, 13 Sep 2018 19:03:55 +0000
Message-ID: <46619.c421116938@nixpkgs.nixlore.dev>
In-Reply-To: <46619@nixpkgs.nixlore.dev>
References: <46619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46619#issuecomment-421116938
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like it failed on darwin running the tests. Failed with `ld: library not found for -lrt`. 

Looking at the mailing list. They do support BSD but OSX was not intentionally supported and doesn't fully work https://lists.eecs.utk.edu/pipermail/perfapi-devel/2015-February/006879.html

I will remove darwin support

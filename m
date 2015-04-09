From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DBIx::Class test failure
Date: Thu, 09 Apr 2015 17:41:48 +0000
Message-ID: <6837.c91304830@nixpkgs.nixlore.dev>
In-Reply-To: <6837@nixpkgs.nixlore.dev>
References: <6837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6837#issuecomment-91304830
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed when DBIxClass is updated to version 0.082820, as it contains the following fix:
https://github.com/dbsrgits/dbix-class/commit/cff17b977312a6ebe079049603df300397c030d9

I will submit a PR soon.

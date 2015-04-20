From: "konobi" <konobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DBIx::Class test failure
Date: Mon, 20 Apr 2015 10:07:45 +0000
Message-ID: <6837.c94413744@nixpkgs.nixlore.dev>
In-Reply-To: <6837@nixpkgs.nixlore.dev>
References: <6837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6837#issuecomment-94413744
X-GitHub-Login: konobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe upgrading the dependency of DBD-SQLite to greater than 1.38_01 should fix this.

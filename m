From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Mon, 21 Oct 2019 11:19:47 +0000
Message-ID: <60788.c544469507@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-544469507
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the webserver test will not pass without the changes in the postgresql module, because manual intervention is required to initialize the database.

From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-wal-receiver: add module
Date: Thu, 25 Jul 2019 14:38:50 +0000
Message-ID: <63799.c515070846@nixpkgs.nixlore.dev>
In-Reply-To: <63799@nixpkgs.nixlore.dev>
References: <63799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63799#issuecomment-515070846
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it actually possible to define the same user in multiple modules?
It must be possible to use this module without enabling PostgreSQL itself.
I could use `mkDefault` for users but I think this would be an ugly workaround.

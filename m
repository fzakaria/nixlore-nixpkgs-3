From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot create DB with services.mysql.initialDatabases.
Date: Thu, 14 Nov 2019 11:59:11 +0000
Message-ID: <73352.c553856637@nixpkgs.nixlore.dev>
In-Reply-To: <73352@nixpkgs.nixlore.dev>
References: <73352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73352#issuecomment-553856637
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.org/nixos/options.html#services.mysql.initialdatabases
> List of database names and their initial schemas that should be used to create databases **on the first startup of MySQL.** The schema attribute is optional: If not specified, an empty database is created.

You're looking for `ensureDatabases`.

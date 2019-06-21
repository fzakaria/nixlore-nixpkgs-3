From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoneminder doesn't start mysql
Date: Fri, 21 Jun 2019 15:59:34 +0000
Message-ID: <63152.c504478539@nixpkgs.nixlore.dev>
In-Reply-To: <63152@nixpkgs.nixlore.dev>
References: <63152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63152#issuecomment-504478539
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg I noticed another issue while I was in there. From https://nixos.org/nixos/options.html#services.mysql.initialdatabases
> List of database names and their initial schemas that should be used to create databases on the first startup of MySQL. The schema attribute is optional: If not specified, an empty database is created.

Please see mentioned PR for fixes.

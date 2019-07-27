From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where did mysqldump go?
Date: Sat, 27 Jul 2019 19:19:44 +0000
Message-ID: <64132.c515707323@nixpkgs.nixlore.dev>
In-Reply-To: <64132@nixpkgs.nixlore.dev>
References: <64132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64132#issuecomment-515707323
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, you didn't need to split them into separate files. I just meant we could add
```
mysql-client = mysql.client;
```
in either `all-packages.nix` or `aliases.nix`.

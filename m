From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud module: document process for using with pgsql unix auth
Date: Sat, 10 Nov 2018 13:14:08 +0000
Message-ID: <50115.c437583047@nixpkgs.nixlore.dev>
In-Reply-To: <50115@nixpkgs.nixlore.dev>
References: <50115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50115#issuecomment-437583047
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From [the docs](https://docs.nextcloud.com/server/12/admin_manual/configuration_server/config_sample_php_parameters.html):

> Your host server name, for example `localhost`, `hostname`, `hostname.example.com`, or the IP address. To specify a port use `hostname:####`; to specify a Unix socket use `localhost:/path/to/socket`.

So is `/tmp` the same as `localhost:/tmp`? Maybe you could even add all of the above to the description.

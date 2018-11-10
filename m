From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud module: document process for using with pgsql unix auth
Date: Sat, 10 Nov 2018 13:26:18 +0000
Message-ID: <50115.c437583722@nixpkgs.nixlore.dev>
In-Reply-To: <50115@nixpkgs.nixlore.dev>
References: <50115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50115#issuecomment-437583722
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The docs of version 14 [(here)](https://docs.nextcloud.com/server/14/admin_manual/configuration_database/linux_database_configuration.html) don't state `localhost:/path/to/socket` but just `/path/to/socket` :) Also, I had to `lsof $(pidof -s postgresql)` to figure out the `/tmp`, so it was on this point I was trying to insist.

As for the other possibilities, they're all standard across all `host` options of all services, aren't they?

From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mysqlBackup don't work with default settings
Date: Sat, 08 Apr 2017 17:16:18 +0000
Message-ID: <24728.c292732251@nixpkgs.nixlore.dev>
In-Reply-To: <24728@nixpkgs.nixlore.dev>
References: <24728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24728#issuecomment-292732251
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `mysql` user has no home directory, so i can't place a `.my.cnf` there.

So i just changed the `user = "root";`

@Mic92 is there a practical reason to use systemd timers over cronjobs? Or just to migrate every aspect of the system to systemd?
